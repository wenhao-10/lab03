##
## Your Name:
## Last Four Digits of SID:
## EEC 170
## Lab 3
###

.data
quot:     .string "Quotient =  "
remain:   .string "Remainder = "
dividend: .string "Dividend =  "
divisor:  .string "Divisor =  "
newln:    .string "\n"
spc:      .string "       "
thank:    .string "Thank You\n"

#These are just sample values. Your program should work for all values  0 <= X <=40955 and 0 < Y <= 4095
X:  .word  1000       #dividend   
Y:  .word  14        #divisor    


.text
.globl main                         # make main available to all project files

main:                               # There should be one main

  
    jal printInput

    lw a1, X                        # a3 = X
    lw a2, Y                        # a4 = Y

    # Divisor is a2 and Dividend in a1, ready to go

    jal myDiv

    jal printResults  
       
# Exit Politely with a Thank You Message

    la a1   thank
    li a0, 4
    ecall
    jal zero, exit                  # Exit program


myDiv:
li   s2, 0        
    mv   s3, a1       #remainder,X

loop:
    bltu s3, a2, done
#
    sub  s3, s3, a2   
    addi s2, s2, 1    

    j    loop

done:
  jalr zero, ra, 0
#parameters to myDiv  -- a1 is the dividend and a2 is the divisor
#return the results in registers s2, and s3 to print correctly

#Your myDiv code goes here.  
#This code should be made as efficient as possible.
 
    



#Make sure you return from the procedure


# Print Routines are provided. Don't Modify!!!

printInput:
        #print dividend=
            li a0, 4
            la a1, dividend
            ecall
            li a0, 1
            lw a1, X
            ecall
            li a0, 4
            la a1, spc
            ecall

        #print divisor=
            li a0, 4
            la a1, divisor
            ecall
            li a0, 1
            lw a1, Y
            ecall
            li a0, 4
            la a1, spc
            ecall
            jalr ra

printResults:
        #print Quotient=
            li a0, 4
            la a1, quot
            ecall
            li a0, 1
            mv a1, s2
            ecall
            li a0, 4
            la a1, spc
            ecall
        #print Remainder=
            li a0, 4
            la a1, remain
            ecall
            li a0, 1
            mv a1, s3
            ecall
            li a0, 4
            la a1, newln    
            ecall
            jalr ra

exit:
    addi a0, zero, 0xA 
    ecall
