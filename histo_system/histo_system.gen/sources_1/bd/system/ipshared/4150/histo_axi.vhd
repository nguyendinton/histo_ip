-------------------------------------------------------------------------------
-- histo_axi.vhd
-- Wrapper AXI4-Lite cho histo_core (de 54 - histo_ip). Day la file TOP khi
-- dong goi IP (Tools > Create and Package New IP). Ten cong s_axi_* theo
-- chuan nen Vivado tu nhan dien giao dien AXI4-Lite, clock va reset.
--
-- Bang thanh ghi (offset byte):
--   0x00 CTRL    R/W  bit0 EN (1 = dem), bit1 CLEAR (ghi 1, tu xoa, doc ve 0)
--   0x04 STATUS  R    bit0 BUSY (dang xoa), bit1 READY (ranh), bit2 SAT
--   0x08 DATA_IN R/W  ghi bit[7:0] = 1 mau; doc lai mau cuoi da ghi
--   0x0C TOTAL   R    tong so mau da dem
--   0x10 ID      R    0x48495354 ("HIST") - dung de kiem tra IP
--   0x14 NBINS   R    so bin
--   0x40..0x7C BIN0..BIN15  R  gia tri bo dem cua tung bin (doc tu BRAM)
--
-- Ghi DATA_IN lien tiep khong lo mat mau: wrapper giu mau cho toi khi loi
-- nhan (s_ready) va khong nhan lenh ghi moi trong luc do.
-- Doc BIN: wrapper tu cho loi ranh (idle) roi moi doc BRAM, va giu RVALID
-- tre them 1 chu ky vi BRAM doc dong bo.
-------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity histo_axi is
  generic (
    C_S_AXI_DATA_WIDTH : integer := 32;
    C_S_AXI_ADDR_WIDTH : integer := 7
  );
  port (
    s_axi_aclk    : in  std_logic;
    s_axi_aresetn : in  std_logic;
    -- write address
    s_axi_awaddr  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
    s_axi_awprot  : in  std_logic_vector(2 downto 0);
    s_axi_awvalid : in  std_logic;
    s_axi_awready : out std_logic;
    -- write data
    s_axi_wdata   : in  std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    s_axi_wstrb   : in  std_logic_vector(C_S_AXI_DATA_WIDTH/8-1 downto 0);
    s_axi_wvalid  : in  std_logic;
    s_axi_wready  : out std_logic;
    -- write response
    s_axi_bresp   : out std_logic_vector(1 downto 0);
    s_axi_bvalid  : out std_logic;
    s_axi_bready  : in  std_logic;
    -- read address
    s_axi_araddr  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
    s_axi_arprot  : in  std_logic_vector(2 downto 0);
    s_axi_arvalid : in  std_logic;
    s_axi_arready : out std_logic;
    -- read data
    s_axi_rdata   : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    s_axi_rresp   : out std_logic_vector(1 downto 0);
    s_axi_rvalid  : out std_logic;
    s_axi_rready  : in  std_logic
  );
end entity;

architecture rtl of histo_axi is
  constant BIN_BITS : integer := 4;
  constant ID_VAL   : std_logic_vector(31 downto 0) := x"48495354";

  signal clk, rst : std_logic;

  -- kenh ghi
  signal awready_r, wready_r, bvalid_r : std_logic := '0';
  -- kenh doc
  type rstate_t is (R_IDLE, R_WAIT, R_LAT, R_RESP);
  signal rstate    : rstate_t := R_IDLE;
  signal arready_r : std_logic := '0';
  signal rvalid_r  : std_logic := '0';
  signal rdata_r   : std_logic_vector(31 downto 0) := (others => '0');
  signal araddr_r  : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (others => '0');

  -- thanh ghi dieu khien
  signal en_r      : std_logic := '0';
  signal clear_p   : std_logic := '0';
  signal s_valid_r : std_logic := '0';
  signal data_r    : std_logic_vector(7 downto 0) := (others => '0');

  -- tin hieu tu loi
  signal c_busy, c_ready, c_sat, c_idle : std_logic;
  signal c_rd_data, c_total : std_logic_vector(31 downto 0);

  -- vung BIN: dia chi 0x40..0x7C (bit 6 = 1)
  function is_bin(a : std_logic_vector) return boolean is
  begin
    return a(6) = '1';
  end function;
begin
  clk <= s_axi_aclk;
  rst <= not s_axi_aresetn;

  ---------------------------------------------------------------------------
  -- Loi histogram
  ---------------------------------------------------------------------------
  u_core : entity work.histo_core
    generic map (DATA_W => 8, BIN_BITS => BIN_BITS, CNT_W => 32)
    port map (
      clk     => clk,
      rst     => rst,
      en      => en_r,
      clear   => clear_p,
      busy    => c_busy,
      s_valid => s_valid_r,
      s_data  => data_r,
      s_ready => c_ready,
      rd_addr => araddr_r(5 downto 2),
      rd_data => c_rd_data,
      total   => c_total,
      sat     => c_sat,
      idle    => c_idle
    );

  ---------------------------------------------------------------------------
  -- Kenh ghi: nhan AW va W cung luc, tra BRESP = OKAY
  ---------------------------------------------------------------------------
  p_write : process(clk)
    variable idx : integer;
  begin
    if rising_edge(clk) then
      awready_r <= '0';
      wready_r  <= '0';
      clear_p   <= '0';

      if rst = '1' then
        bvalid_r  <= '0';
        en_r      <= '0';
        s_valid_r <= '0';
        data_r    <= (others => '0');
      else
        -- loi da nhan mau -> ha s_valid
        if s_valid_r = '1' and c_ready = '1' then
          s_valid_r <= '0';
        end if;

        -- master da nhan phan hoi
        if bvalid_r = '1' and s_axi_bready = '1' then
          bvalid_r <= '0';
        end if;

        -- nhan lenh ghi moi (chan neu con mau chua duoc loi nhan)
        if s_axi_awvalid = '1' and s_axi_wvalid = '1' and
           bvalid_r = '0' and awready_r = '0' and s_valid_r = '0' then
          awready_r <= '1';
          wready_r  <= '1';
          bvalid_r  <= '1';
          idx := to_integer(unsigned(s_axi_awaddr(5 downto 2)));
          if not is_bin(s_axi_awaddr) and s_axi_wstrb(0) = '1' then
            case idx is
              when 0 =>                       -- CTRL
                en_r    <= s_axi_wdata(0);
                clear_p <= s_axi_wdata(1);
              when 2 =>                       -- DATA_IN
                data_r    <= s_axi_wdata(7 downto 0);
                s_valid_r <= '1';
              when others => null;            -- thanh ghi chi doc: bo qua
            end case;
          end if;
        end if;
      end if;
    end if;
  end process;

  ---------------------------------------------------------------------------
  -- Kenh doc
  --   R_IDLE : nhan dia chi
  --   R_WAIT : thanh ghi thuong -> tra ngay; vung BIN -> cho loi idle
  --   R_LAT  : BRAM da chot dia chi o canh vua roi, lay du lieu
  --   R_RESP : giu RVALID toi khi RREADY
  ---------------------------------------------------------------------------
  p_read : process(clk)
    variable idx : integer;
  begin
    if rising_edge(clk) then
      arready_r <= '0';
      if rst = '1' then
        rstate   <= R_IDLE;
        rvalid_r <= '0';
      else
        case rstate is
          when R_IDLE =>
            if s_axi_arvalid = '1' and arready_r = '0' then
              arready_r <= '1';
              araddr_r  <= s_axi_araddr;
              rstate    <= R_WAIT;
            end if;

          when R_WAIT =>
            if is_bin(araddr_r) then
              -- loi ranh: o canh nay BRAM chot dout_b = ram(rd_addr) an toan
              if c_idle = '1' then
                rstate <= R_LAT;
              end if;
            else
              idx := to_integer(unsigned(araddr_r(5 downto 2)));
              rdata_r <= (others => '0');
              case idx is
                when 0 => rdata_r(0) <= en_r;
                when 1 => rdata_r(0) <= c_busy;
                          rdata_r(1) <= c_idle and not s_valid_r;
                          rdata_r(2) <= c_sat;
                when 2 => rdata_r(7 downto 0) <= data_r;
                when 3 => rdata_r <= c_total;
                when 4 => rdata_r <= ID_VAL;
                when 5 => rdata_r <= std_logic_vector(to_unsigned(2**BIN_BITS, 32));
                when others => null;
              end case;
              rvalid_r <= '1';
              rstate   <= R_RESP;
            end if;

          when R_LAT =>
            rdata_r  <= c_rd_data;
            rvalid_r <= '1';
            rstate   <= R_RESP;

          when R_RESP =>
            if s_axi_rready = '1' then
              rvalid_r <= '0';
              rstate   <= R_IDLE;
            end if;
        end case;
      end if;
    end if;
  end process;

  s_axi_awready <= awready_r;
  s_axi_wready  <= wready_r;
  s_axi_bresp   <= "00";
  s_axi_bvalid  <= bvalid_r;
  s_axi_arready <= arready_r;
  s_axi_rdata   <= rdata_r;
  s_axi_rresp   <= "00";
  s_axi_rvalid  <= rvalid_r;

end architecture;
