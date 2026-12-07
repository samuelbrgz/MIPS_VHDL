library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mips is
  Port ( 
   clk     	: in  std_logic;
	rst     	: in  std_logic;
	zero            : out std_logic;
   overflow        : out std_logic;
	Result        	: out std_logic_vector(31 downto 0);
	WriteData	: out std_logic_vector(31 downto 0);
	PC		: out std_logic_vector(31 downto 0);
	PCBranch	: out std_logic_vector(31 downto 0)
);
end mips;

architecture Behavioral of mips is

    signal PCNext : std_logic_vector(31 downto 0);
    signal Instr : std_logic_vector(31 downto 0);
    signal PCPlus4 : std_logic_vector(31 downto 0);
    signal SrcA : std_logic_vector(31 downto 0);
    signal SrcB : std_logic_vector(31 downto 0);
    signal WriteReg : std_logic_vector(4 downto 0);
    signal SignImm : std_logic_vector(31 downto 0);
    signal SignImmSh : std_logic_vector(31 downto 0);
    signal ALUResult : std_logic_vector(31 downto 0);
    signal ReadData : std_logic_vector(31 downto 0);
	 signal PCSrc : std_logic;
	 
	 signal PCBranchInternal : std_logic_vector(31 downto 0);
	 signal PCInternal : std_logic_vector(31 downto 0);
	 signal OverflowInternal : std_logic;
	 signal ResultInternal : std_logic_vector(31 downto 0);
	 signal WriteDataInternal : std_logic_vector(31 downto 0);
	 signal ZeroInternal : std_logic;

    signal MemtoReg : std_logic;
    signal MemWrite : std_logic;
    signal Branch : std_logic;
    signal ALUControl : std_logic_vector(2 downto 0);
    signal ALUSrc : std_logic;
    signal RegDst : std_logic;
    signal RegWrite : std_logic;
		
	component adder is 
	port(
		a, b: in STD_LOGIC_VECTOR(31 downto 0);
		y: out STD_LOGIC_VECTOR(31 downto 0)
	);
	end component;

	component signext is 
	port(
		a: in STD_LOGIC_VECTOR(15 downto 0);
		y: out STD_LOGIC_VECTOR(31 downto 0)
	);
	end component;

	component mux2 is
	generic(width: integer);
	port(
		d0, d1: in STD_LOGIC_VECTOR(width-1 downto 0);
		s:in STD_LOGIC;
		y:out STD_LOGIC_VECTOR(width-1 downto 0)
	);
	end component;			

    component flopr is 
	 generic(width: integer);
        port(
            clk   : in STD_LOGIC; 
            rst : in STD_LOGIC;
            d     : in STD_LOGIC_VECTOR(width-1 downto 0);
            q     : out STD_LOGIC_VECTOR(width-1 downto 0)
        );
    end component;

    component imem is
        port (
            addr : in  std_logic_vector(7 downto 0);
            rd   : out std_logic_vector(31 downto 0)
        );
    end component;

    component regfile is 
        port(
            clk           : in STD_LOGIC;
            we3           : in STD_LOGIC;
            rst           : in STD_LOGIC;
            ra1, ra2, wa3 : in STD_LOGIC_VECTOR(4 downto 0);
            wd3           : in STD_LOGIC_VECTOR(31 downto 0);
            rd1, rd2      : out STD_LOGIC_VECTOR(31 downto 0)
        );
    end component;

    component controller is 
        port(
            op, funct  : in STD_LOGIC_VECTOR(5 downto 0);
            memtoreg   : out STD_LOGIC;
            memwrite   : out STD_LOGIC;
	        branch     : out STD_LOGIC;
            alusrc     : out STD_LOGIC;
            regdst     : out STD_LOGIC;
            regwrite   : out STD_LOGIC;
            alucontrol : out STD_LOGIC_VECTOR(2 downto 0)
        );
    end component;
    
    component alu is
        Port ( 
		alucontrol	: in std_logic_vector(2 downto 0);
		SrcA		:  in std_logic_vector(31 downto 0);
		SrcB		:  in std_logic_vector(31 downto 0);
		aluresult	:  out std_logic_vector(31 downto 0);
        overflow    : out STD_LOGIC;
        shamt       : in std_logic_vector(4 downto 0);
		zero   		: out STD_LOGIC
        );
    end component;
	 
	component sl2 is 
	port(
		a: in STD_LOGIC_VECTOR(31 downto 0);
		y: out STD_LOGIC_VECTOR(31 downto 0)
	);
	end component; 

begin

    pcmux: mux2 generic map(32)
    port map(
        d0 => PCPlus4, 
	     d1 => PCBranchInternal, 
        s => PCSrc, 
        y => PCNext
    );	 
	 
    pcreg: flopr generic map(32) 
    port map(
        clk   => clk,
        rst   => rst,
        d     => PCNext,
        q     => PCInternal
    );	 
	 
    imem1: imem
    port map(
        addr => PCInternal(9 downto 2),
        rd   => Instr
    );	 
	 
    pcadd1: adder
    port map(
        a  => PCInternal,
        b  => x"00000004",
        y  => PCPlus4
    );
	 
    se: signext
    port map(
	    a => Instr(15 downto 0),
       y => SignImm
    );

    immsh: sl2
    port map(
	    a => SignImm,
        y => SignImmSh
    );	 
	 
    pcadd2: adder
    port map(
        a => SignImmSh,
        b => PCPlus4,
        y => PCBranchInternal
    );
	  
    cont: controller
    port map(
        op         => Instr(31 downto 26),
        funct      => Instr(5 downto 0),
        memtoreg   => MemtoReg,
        memwrite   => MemWrite,
	     branch     => Branch,
        alusrc     => ALUSrc,
        regdst     => RegDst,
        regwrite   => RegWrite,
        alucontrol => ALUControl  
    );

    rf: regfile
    port map(
        clk => clk,
        we3 => RegWrite and not OverflowInternal,
        rst => rst,
        ra1 => Instr(25 downto 21), 
        ra2 => Instr(20 downto 16), 
        wa3 => WriteReg, 
        wd3 => ALUResult,
        rd1 => SrcA, 
        rd2 => WriteDataInternal
    );
    
    wrmux: mux2 generic map(5)
    port map(
        d0=> Instr(20 downto 16), 
        d1=> Instr(15 downto 11), 
        s => RegDst,
        y => WriteReg 
    );
        
    srcbmux: mux2 generic map(32)
    port map(
        d0=> WriteDataInternal,
        d1=> SignImm,
        s => ALUSrc,
        y => SrcB
    );

    mainalu: alu
    port map(
	    alucontrol => ALUControl,
       SrcA       => SrcA,
       SrcB       => SrcB,
       aluresult  => ALUResult,
       overflow   => OverflowInternal,
       shamt      => Instr(10 downto 6),
	    zero       => ZeroInternal
    );
	 
	 Result <= ALUResult;
	 PCSrc <= Branch and ZeroInternal;
	 PCBranch <= PCBranchInternal;
	 PC <= PCInternal;
	 overflow <= OverflowInternal;
	 WriteData <= WriteDataInternal;
	 zero <= ZeroInternal;
end Behavioral;
