/*
* Engr220L - Lab 8
* Date: 10/17/2022
* Author: ajm94
*
* This assembly code defines the BinarySearch() function 
* as explained below.  It is intended for use in Engr220L-#8
* with the associated Lab 8 main.c file.  
* 
*/

/*
    C-STYLE DECLARATION:
    int BinarySearch(int* arrayToSearchIn, int valueBeingSearchedFor, 
                     unsigned int startIndex, unsigned int endIndex);
    
    REGISTERS:
    <TODO: list the registers you use within the function here 
           including a description of each.  Hint - relate these 
           directly to the C-Code variables, parameters, etc. 
           A possible solution could use 7 registers. >
		   
		   
    
    CASES:
    <TODO: list the recursive and base-case options here.  This will 
           help relate the assembly and C-code.  Hint - take these 
           directly from the algorithm explained in the C-Code and 
           explain how they will operate in terms of the registers instead. >
*/

.global BinarySearch
BinarySearch:

/*****************/
/* push to stack */

/* <TODO: list the registers that need to be protected on the stack 
          in a comment, then push their values onto the stack.  
          Hint - A possible solution could require 5 registers to 
          be protected, including ra. Lab7 slide deck shows an example. > */
		  
		  addi sp, sp, 4
		  stw ra, 0(sp)
		  add r3, r7, r0
		  
/*****************************/
/* calculate local variables */

/* <TODO: refer to the BinarySearchCalculations.pdf document> */
/* <TODO: setup the values of the registers in such a way that the 
          following code can check which of the cases we are currently in.
          Hint - this corresponds to the C-Code local variable assignments. > */
		  
		/* const unsigned int midIndex = ( startIndex + ( ( endIndex - startIndex ) / 2 ) ); */
		sub r2, r7, r6
		srli r2, r2, 1
		add r7, r6, r2
		
		/* const int midValue = arrayToSearchIn[midIndex]; */
		add r2, r7, r7
		add r2, r2, r2
		add r2, r2, r4
		ldw r2, 0(r2)
		
/***************/
/* check cases */

/* <TODO: check which case we are in and take the appropriate action.
          Hint - use conditional branches to "skip around" cases that we are not in.
          Hint - the action we take in each case is to set the return value and 
          then proceed to the end without checking for any other cases. > */
		  
		  /* if ( midValue == valueBeingSearchedFor ) */
		  bne r2, r5, elifSiEqEi
		  add r2, r7, r0
		  br end_BS
		  
		elifSiEqEi:
		/* else if ( startIndex == endIndex ) */
			bne r3, r6, elifVbsfLtMv
			subi r2, r0, 1
			br end_BS
			
		/* else if ( valueBeingSearchedFor < midValue ) */
		elifVbsfLtMv:
			bge r5, r2, elifVbsfGtMv
			subi r7, r7, 1
			call BinarySearch
			br end_BS
		
		elifVbsfGtMv:
			addi r6, r7, 1
			add r7, r3, r0
			call BinarySearch
			br end_BS
		
/******************/
/* pop from stack */

/* <TODO: list the registers that need to be protected on the stack 
          in a comment, then pop their values off the stack.  
          Hint - A possible solution could require 5 registers to 
          be protected, including ra. Lab7 slide deck shows an example. 
          Hint - this needs to happen in all cases, dont "skip around" it. > */		
		
		end_BS:
			ldw ra, 0(sp)
			addi sp, sp, 4
			ret
		
		
		