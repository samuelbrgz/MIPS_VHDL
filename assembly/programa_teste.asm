#Programa_teste.asm

#Trabalho Final-Arquitetura

#Grupo: Eloisa Franco,João Sergio, Matheus Mesquita e Samuel Borges

# Testa as instrucoes add, sub, and, or e xor do processador.
# O mesmo codigo e usado no MARS, no DrMIPS e no VHDL.

#Valores Iniciais 
# $s1 = 0x0000000C (12) / $s2 = 0x00000001 (1) - Positivos
# $s3 = 0xFFFFFFF6 (-10) / $s4 =0xFFFFFFFB (-5)  - Negativos
# $s5 = 0x7FFFFFF /$s6 = 0x80000000- Overflow
#Demais registradores = 0

.text

# AND
add $t0,$s1,$s3        #Pos + neg = 12 + (-10) = 2         	$t0 = 0x00000002
add $t1, $s1, $zero    # com zero: 12 + 0 = 12             	$t1 = 0x0000000C
add $s0, $s3, $s4      # neg + neg: -10 + (-5) = -15       	$s0 = 0xFFFFFFF1

# SUB
sub $t2, $s2, $s1      # pos - pos: 1 - 12 = -11        	$t2 = 0xFFFFFFF5
sub $t3, $t2, $s3      # usa $t2 anterior: -11 - (-10) = -1   $t3 = 0xFFFFFFFF
sub $t4, $s3, $zero    # com zero: -10 - 0 = -10        	t4 = 0xFFFFFFF6
sub $s7, $s1, $s1      # resultado zero: 12 - 12 = 0    	$s7 = 0x00000000 

# AND
and $t5, $s3, $s1      # 4 combinacoes de bits          	$t5 = 0x00000004
and $t6, $s1, $zero    # com zero                       	$t6 = 0x00000000

# OR
or  $t7, $s3, $s1      # 4 combinacoes de bits          	$t7 = 0xFFFFFFFE
or  $t8, $s1, $zero    # com zero                       	$t8 = 0x0000000C

# XOR 
xor $t9, $s3, $s1      # 4 combinacoes de bits          	$t9 = 0xFFFFFFFA
xor $a0, $s3, $zero    # com zero                       	$ta0 = 0xFFFFFFF6


# Caso de escrita em zero e overflow
add $zero, $s1, $s1    # escrita em $zero               	$zero continua 0x00000000
add $v0, $s5, $s2      # OVERFLOW: 0x7FFFFFFF + 1       	$v0 nao muda (0x00000000)
sub $v1, $s6, $s2      # OVERFLOW: 0x80000000 - 1       	$v1 



