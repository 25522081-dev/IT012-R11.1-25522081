# Nguyen Huynh Vu - 25522081
# Ma nguon 5 -- bao cao ca nam (du lieu va main)
.data
reading: .word 990, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
m1:  .asciiz "Thang "
m2:  .asciiz ": "
m3:  .asciiz " kWh - bac "
mt:  .asciiz "Tong: "
nl:  .asciiz "\n"
.text
.globl main
main:
  li   $s0, 111         # hai gia tri dung de kiem tra
  li   $s2, 222
  la   $a0, reading
  li   $a1, 12
  jal  year_report
  add  $t0, $v0, $zero  # tong dien nang
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

# Ma nguon 6 -- cac thu tuc (dat sau Ma nguon 5)
# year_report: $a0 = dia chi reading, $a1 = so thang
#   in tung thang, tra ve $v0 = tong dien nang
#   su dung: $ra, $s0-$s4 (da bao toan qua stack), $t0, $t1, $a0-$a2, $v0
year_report:
  addi $sp, $sp, -24
  sw   $ra, 20($sp)
  sw   $s0, 16($sp)
  sw   $s1, 12($sp)
  sw   $s2, 8($sp)
  sw   $s3, 4($sp)
  sw   $s4, 0($sp)

  add  $s0, $a0, $zero  # $s0 = dia chi reading (base reading)
  add  $s1, $a1, $zero  # $s1 = 12
  li   $s2, 0           # $s2 = 0 (khoi tao i)
  li   $s3, 0           # $s3 = 0 (khoi tao tong)
Loop:
  beq  $s2, $s1, Done

  sll  $t0, $s2, 2      # $t0 = i * 4 (offset)
  add  $t1, $s0, $t0
  lw   $a0, 0($t1)      # reading[i]
  lw   $a1, 4($t1)      # reading[i+1]
  jal  usage

  add  $s4, $v0, $zero
  add  $s3, $s3, $s4

  add  $a0, $s4, $zero
  jal  tier
  addi $a0, $s2, 1
  add  $a1, $s4, $zero
  add  $a2, $v0, $zero
  jal  print_line

  addi $s2, $s2, 1
  j    Loop

Done:
  add  $v0, $s3, $zero

  lw   $s4, 0($sp)
  lw   $s3, 4($sp)
  lw   $s2, 8($sp)
  lw   $s1, 12($sp)
  lw   $s0, 16($sp)
  lw   $ra, 20($sp)
  addi $sp, $sp, 24

  jr   $ra

usage:
  sub  $v0, $a1, $a0
  jr   $ra

# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4), su dung: $t1, $v0
tier:
  slti $t1, $a0, 101
  beq  $t1, 0, Bac2
  addi $v0, $zero, 1
  j    Exit
Bac2:
  slti $t1, $a0, 151
  beq  $t1, 0, Bac3
  addi $v0, $zero, 2
  j    Exit
Bac3:
  slti $t1, $a0, 201
  beq  $t1, 0, Bac4
  addi $v0, $zero, 3
  j    Exit
Bac4:
  addi $v0, $zero, 4
Exit:
  jr   $ra

# print_line (cho san): $a0 = thang, $a1 = dien nang, $a2 = bac
print_line:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  li   $v0, 1
  add  $a0, $a2, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  jr   $ra
