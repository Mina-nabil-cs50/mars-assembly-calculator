.data #start of data what stores strings and variables 

msg1: .asciiz "\nEnter first number: " #the msg for the first number  
msg2: .asciiz "Enter second number: " #the msg for the second number 

menu: .asciiz "\nChoose operation:\n1. Addition\n2. Subtraction\n3. Multiplication\n4. Division\nEnter choice: " 
#menu that shows all operations

resultMsg: .asciiz "\nResult = " #the msg for the result 

invalidOp: .asciiz "\nInvalid operation selected.\n" #the msg when choosing an invalid operator

divZero: .asciiz "\nError: Cannot divide by zero.\n" #the msg when dividing by zero

continueMsg: .asciiz "\nDo you want another operation?\n1. Yes\n2. No\nEnter choice: " 
#menu asking if user wants to continue

invalidChoice: .asciiz "\nInvalid choice. Please enter 1 or 2.\n"
#the msg when user enters invalid continue choice

lastResultMsg: .asciiz "\nLast result = " #msg before printing last result

byeMsg: .asciiz "\nProgram terminated.\n" #goodbye msg when ending the program


.text #the start of the code

.globl main #makes main visible to the system

main: #the program starts here

loop: #start of the main loop

    li $v0, 4 #load syscall 4 for printing string
    la $a0, msg1 #load the address of first msg into $a0
    syscall #print the msg

    li $v0, 5 #load syscall 5 for reading integer
    syscall #take integer from user

    move $t0, $v0 #store first number inside $t0
    li $v0, 4 #load syscall 4 for printing string
    la $a0, msg2 #load address of second msg into $a0
    syscall #print the msg

    li $v0, 5 #load syscall 5 for reading integer
    syscall #take integer from user

    move $t1, $v0 #store second number inside $t1
    li $v0, 4 #load syscall 4 for printing string
    la $a0, menu #load address of operation menu
    syscall #print the menu

    li $v0, 5 #load syscall 5 for reading integer
    syscall #take operation choice from user

    move $t2, $v0 #store operation choice inside $t2
    beq $t2, 1, addition #if choice = 1 go to addition
    beq $t2, 2, subtraction #if choice = 2 go to subtraction
    beq $t2, 3, multiplication #if choice = 3 go to multiplication
    beq $t2, 4, division #if choice = 4 go to division

    li $v0, 4 #load syscall 4 for printing string
    la $a0, invalidOp #load address of invalid operation msg
    syscall #print invalid operation msg

    j loop #jump back to start of loop

addition: #addition section starts here

    add $t3, $t0, $t1 #add first and second numbers and store result in $t3

    li $v0, 4 #load syscall 4 for printing string
    la $a0, resultMsg #load result msg
    syscall #print result msg

    li $v0, 1 #load syscall 1 for printing integer
    move $a0, $t3 #move result into $a0
    syscall #print the result

    j askContinue #jump to continue section

subtraction: #subtraction section starts here

    sub $t3, $t0, $t1 #subtract second number from first number

    li $v0, 4 #load syscall 4 for printing string
    la $a0, resultMsg #load result msg
    syscall #print result msg

    li $v0, 1 #load syscall 1 for printing integer
    move $a0, $t3 #move result into $a0
    syscall #print the result

    j askContinue #jump to continue section

multiplication: #multiplication section starts here

    mul $t3, $t0, $t1 #multiply first and second numbers

    li $v0, 4 #load syscall 4 for printing string
    la $a0, resultMsg #load result msg
    syscall #print result msg

    li $v0, 1 #load syscall 1 for printing integer
    move $a0, $t3 #move result into $a0
    syscall #print the result

    j askContinue #jump to continue section

division: #division section starts here

    beq $t1, $zero, divideZeroError #if second number is zero go to error

    mtc1 $t0, $f0 #move first integer into floating point register
    mtc1 $t1, $f1 #move second integer into floating point register

    cvt.s.w $f0, $f0 #convert first integer into float
    cvt.s.w $f1, $f1 #convert second integer into float

    div.s $f2, $f0, $f1 #divide first float by second float

    li $v0, 4 #load syscall 4 for printing string
    la $a0, resultMsg #load result msg
    syscall #print result msg

    li $v0, 2 #load syscall 2 for printing float
    mov.s $f12, $f2 #move float result into $f12
    syscall #print float result

    j askContinue #jump to continue section

divideZeroError: #division by zero error section

    li $v0, 4 #load syscall 4 for printing string
    la $a0, divZero #load division by zero error msg
    syscall #print error msg

    j askContinue #jump to continue section

askContinue: #continue section starts here

continueLoop: #loop for validating continue choice

    li $v0, 4 #load syscall 4 for printing string
    la $a0, continueMsg #load continue menu msg
    syscall #print continue menu

    li $v0, 5 #load syscall 5 for reading integer
    syscall #take continue choice from user

    move $t4, $v0 #store continue choice in $t4

    beq $t4, 1, loop #if choice = 1 restart program
    beq $t4, 2, exit #if choice = 2 exit program

    li $v0, 4 #load syscall 4 for printing string
    la $a0, invalidChoice #load invalid choice msg
    syscall #print invalid choice msg

    j continueLoop #repeat continue menu again

exit: #exit section starts here

    li $v0, 4 #load syscall 4 for printing string
    la $a0, lastResultMsg #load last result msg
    syscall #print last result msg

    li $v0, 1 #load syscall 1 for printing integer
    move $a0, $t3 #move last result into $a0
    syscall #print last result

    li $v0, 4 #load syscall 4 for printing string
    la $a0, byeMsg #load goodbye msg
    syscall #print goodbye msg

    li $v0, 10 #load syscall 10 for ending program
    syscall #terminate the program


















