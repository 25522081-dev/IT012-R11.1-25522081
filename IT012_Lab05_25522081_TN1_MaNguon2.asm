# Nguyen Huynh Vu - 25522081
# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall
  # >>> dat tham so va goi tier
  add $a0, $zero, $v0
  jal tier
  # >>> in "Bac: " roi in ket qua cua tier
  
  # dung $t2 de giu lai ket qua $v0
  add $t2, $zero, $v0
  
  li $v0, 4 
  la $a0, msg
  syscall
  
  li $v0, 1 
  add $a0, $t2, $zero
  syscall
  
  li   $v0, 10
  syscall
# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
tier:
  # >>> xac dinh bac theo Bang 2
  slti $t1,$a0,101
  beq $t1, 0, Bac2
  addi $v0, $zero, 1
  j Exit
  Bac2:
  slti $t1,$a0,151
  beq $t1, 0, Bac3
  addi $v0, $zero, 2
  j Exit
  Bac3:
  slti $t1,$a0,201
  beq $t1, 0, Bac4
  addi $v0, $zero, 3
  j Exit
  Bac4:
  addi $v0, $zero, 4
  Exit:
  jr $ra
  
  
