-------------------------------------------------------------------------------
-- histo_core.vhd
-- Loi IP bieu do tan suat (histogram) - de 54 (histo_ip)
--   * Du lieu vao 8 bit, 2^BIN_BITS bin (mac dinh 16 bin)
--   * Bo dem moi bin luu trong BRAM noi (ram_style = "block")
--   * Cong A : loi doc - cong 1 - ghi lai (read-modify-write)
--   * Cong B : phan mem doc ket qua (chi doc, tre 1 chu ky)
--   * Tu xoa BRAM sau reset va khi co lenh CLEAR
--
-- Moi mau mat 3 chu ky (IDLE -> READ -> WRITE), s_ready = '0' trong luc xu ly
-- nen khong bao gio xay ra xung dot doc-sau-ghi (RAW hazard), ke ca khi hai
-- mau lien tiep roi vao cung mot bin.
-------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity histo_core is
  generic (
    DATA_W   : positive := 8;
    BIN_BITS : positive := 4;    -- so bin = 2**BIN_BITS
    CNT_W    : positive := 32
  );
  port (
    clk     : in  std_logic;
    rst     : in  std_logic;     -- reset dong bo, muc cao
    -- dieu khien
    en      : in  std_logic;     -- '1' = dem, '0' = nhan mau nhung bo qua
    clear   : in  std_logic;     -- xung 1 chu ky: xoa toan bo bin
    busy    : out std_logic;     -- '1' khi dang xoa BRAM
    -- dong du lieu vao (bat tay valid/ready)
    s_valid : in  std_logic;
    s_data  : in  std_logic_vector(DATA_W-1 downto 0);
    s_ready : out std_logic;
    -- phan mem doc ket qua (cong B), du lieu ra sau 1 chu ky
    rd_addr : in  std_logic_vector(BIN_BITS-1 downto 0);
    rd_data : out std_logic_vector(CNT_W-1 downto 0);
    -- trang thai
    total   : out std_logic_vector(CNT_W-1 downto 0);  -- tong so mau da dem
    sat     : out std_logic;                           -- co bin bi bao hoa (sticky)
    idle    : out std_logic    -- '1' = khong xoa, khong doc-cong-ghi, khong ghi BRAM
                               --       -> doc cong B luc nay an toan (khong va cham)
  );
end entity;

architecture rtl of histo_core is
  constant NBINS   : positive := 2**BIN_BITS;
  constant CNT_MAX : unsigned(CNT_W-1 downto 0) := (others => '1');

  -- ===== BRAM =====
  type ram_t is array (0 to NBINS-1) of std_logic_vector(CNT_W-1 downto 0);
  signal ram : ram_t := (others => (others => '0'));
  attribute ram_style : string;
  attribute ram_style of ram : signal is "block";   -- ep Vivado dung BRAM

  signal addr_a : unsigned(BIN_BITS-1 downto 0) := (others => '0');
  signal we_a   : std_logic := '0';
  signal din_a  : std_logic_vector(CNT_W-1 downto 0) := (others => '0');
  signal dout_a : std_logic_vector(CNT_W-1 downto 0) := (others => '0');
  signal dout_b : std_logic_vector(CNT_W-1 downto 0) := (others => '0');

  -- ===== FSM =====
  type state_t is (S_CLR, S_IDLE, S_READ, S_WRITE);
  signal state     : state_t := S_CLR;      -- tu xoa ngay sau cau hinh
  signal clr_idx   : unsigned(BIN_BITS-1 downto 0) := (others => '0');
  signal clr_pend  : std_logic := '0';
  signal total_r   : unsigned(CNT_W-1 downto 0) := (others => '0');
  signal sat_r     : std_logic := '0';
begin

  ---------------------------------------------------------------------------
  -- Mau suy ra BRAM: doc co thanh ghi (bat buoc de Vivado dung BRAM)
  -- Cong A: doc/ghi (read-first), cong B: chi doc
  ---------------------------------------------------------------------------
  p_bram : process(clk)
  begin
    if rising_edge(clk) then
      if we_a = '1' then
        ram(to_integer(addr_a)) <= din_a;
      end if;
      dout_a <= ram(to_integer(addr_a));
      dout_b <= ram(to_integer(unsigned(rd_addr)));
    end if;
  end process;

  ---------------------------------------------------------------------------
  -- FSM dieu khien
  --   S_CLR  : ghi 0 lan luot vao tung bin (NBINS chu ky)
  --   S_IDLE : nhan mau, dua dia chi bin ra cong A
  --   S_READ : BRAM dang doc (dout_a hop le o chu ky sau)
  --   S_WRITE: cong 1 (hoac giu nguyen neu bao hoa) va ghi lai
  ---------------------------------------------------------------------------
  p_fsm : process(clk)
  begin
    if rising_edge(clk) then
      we_a <= '0';

      -- chot lenh CLEAR neu den luc dang ban
      if clear = '1' then
        clr_pend <= '1';
      end if;

      if rst = '1' then
        state    <= S_CLR;
        clr_idx  <= (others => '0');
        clr_pend <= '0';
        total_r  <= (others => '0');
        sat_r    <= '0';
      else
        case state is

          when S_CLR =>
            we_a  <= '1';
            addr_a <= clr_idx;
            din_a <= (others => '0');
            if clr_idx = NBINS-1 then
              clr_idx <= (others => '0');
              state   <= S_IDLE;
            else
              clr_idx <= clr_idx + 1;
            end if;

          when S_IDLE =>
            if clr_pend = '1' or clear = '1' then
              clr_pend <= '0';
              total_r  <= (others => '0');
              sat_r    <= '0';
              state    <= S_CLR;
            elsif s_valid = '1' and en = '1' then
              -- chi so bin = BIN_BITS bit cao cua du lieu
              addr_a <= unsigned(s_data(DATA_W-1 downto DATA_W-BIN_BITS));
              state  <= S_READ;
            end if;
            -- s_valid = '1' va en = '0': mau duoc nhan (s_ready = '1') roi bo qua

          when S_READ =>
            state <= S_WRITE;

          when S_WRITE =>
            we_a <= '1';
            if unsigned(dout_a) = CNT_MAX then
              din_a <= dout_a;                       -- bao hoa, khong tran
              sat_r <= '1';
            else
              din_a <= std_logic_vector(unsigned(dout_a) + 1);
            end if;
            if total_r /= CNT_MAX then
              total_r <= total_r + 1;
            end if;
            state <= S_IDLE;

        end case;
      end if;
    end if;
  end process;

  s_ready <= '1' when state = S_IDLE and clr_pend = '0' and clear = '0' and rst = '0' else '0';
  busy    <= '1' when state = S_CLR or clr_pend = '1' else '0';
  rd_data <= dout_b;
  total   <= std_logic_vector(total_r);
  sat     <= sat_r;
  idle    <= '1' when state = S_IDLE and we_a = '0' and clr_pend = '0' else '0';

end architecture;
