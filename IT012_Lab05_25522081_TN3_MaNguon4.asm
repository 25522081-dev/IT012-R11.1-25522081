#Nguyen Huynh Vu - 25522081
# Ma nguon 4 -- thu tuc long nhau (co loi)
.data
m1: .asciiz "Dien nang: "
nl: .asciiz "\n"
.text
.globl main
main:
  li   $a0, 1000
  li   $a1, 1095
  jal  report
  li   $v0, 10
  syscall
# report: in dien nang cua mot thang
report:
# luu lai $ra tra ve main
  addi $sp, $sp, -4
  sw $ra, 0($sp)
 
  jal  usage            # $v0 = dien nang
  add  $t0, $v0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  
# lay gia tri stack tra cho $ra 
  lw $ra, 0($sp)
  addi $sp, $sp, 4

  jr   $ra
usage:
  sub $v0, $a1, $a0 
  jr $ra 