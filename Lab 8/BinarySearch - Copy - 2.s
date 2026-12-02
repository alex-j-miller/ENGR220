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
		  
		  stw sp, 4(ra)
		  subi sp, sp, 4
		  
		  stw sp, 4(r16)
		  subi sp, sp, 4
		  
		  stw sp, 4(r17)
		  subi sp, sp, 4
		  
		  stw sp, 4(r18)
		  subi sp, sp, 4
		  
		  stw sp, 4(r19)
		  subi sp, sp, 4

/*****************************/
/* calculate local variables */

/* <TODO: refer to the BinarySearchCalculations.pdf document> */
/* <TODO: setup the values of the registers in such a way that the 
          following code can check which of the cases we are currently in.
          Hint - this corresponds to the C-Code local variable assignments. > */
		/* 
		
		Out
		r16 = arrayToSearchIn
		r17 = valueBeingSearchedFor
		r18 = startIndex
		r19 = endIndex
		r20 = working register
		r21 = midIndex
		r22 = midValue
		r23 = offset
		*/
		
		
		
		
		/* const unsigned int midIndex = ( startIndex + ( ( endIndex - startIndex ) / 2 ) ); */
		sub r20, r19, r18
		srli r20, r20, 1
		add r21, r18, r20
		
		/* const int midValue = arrayToSearchIn[midIndex];
			convert the offset of the middle index from elements to bytes */
		muli r23, r21, 4
			/* add the midOffset the to address of the start of the array to get midAddress */
		add r20, r23, r17
			/* load the value at midAddress from memory into rZ */
		ldw r22, r23(r18)
		
			
/***************/
/* check cases */

/* <TODO: check which case we are in and take the appropriate action.
          Hint - use conditional branches to "skip around" cases that we are not in.
          Hint - the action we take in each case is to set the return value and 
          then proceed to the end without checking for any other cases. > */

		/* if ( midValue == valueBeingSearchedFor ) */
		beq r22, r17, ifMvEqVbsf
		/* else if ( startIndex == endIndex ) */
		beq r18, r19, elifSiEqEi
		/* else if ( valueBeingSearchedFor < midValue ) */
		blt r17, r22, elifVbsfLtMv
		/* else if ( valueBeingSearchedFor > midValue ) */
		bgt r17, r22, elifVbsfGtMv
		
	
		
		/******************/
/* pop from stack */

/* <TODO: list the registers that need to be protected on the stack 
          in a comment, then pop their values off the stack.  
          Hint - A possible solution could require 5 registers to 
          be protected, including ra. Lab7 slide deck shows an example. 
          Hint - this needs to happen in all cases, dont "skip around" it. > */
		  
		  ldw sp, 4(ra)
		  addi sp, sp, 4
		  
		  ldw sp, 4(r16)
		  addi sp, sp, 4
		  
		  ldw sp, 4(r17)
		  addi sp, sp, 4
		  
		  ldw sp, 4(r18)
		  addi sp, sp, 4
		  
		  ldw sp, 4(r19)
		  addi sp, sp, 4
		  
		  ret
		
		
		/* midValue == valueBeingSearchedFor */
		ifMvEqVbsf:
			/* return midIndex; */
			addi r2, r21, 0
			ret
			
		/* startIndex == endIndex */
		elifSiEqEi:
			/* return -1; */
			addi r2, r0, -1
			ret


	
		/* valueBeingSearchedFor < midValue */
		elifVbsfLtMv:
			/* return BinarySearchC( arrayToSearchIn, valueBeingSearchedFor, startIndex, midIndex-1 ); */
			addi r4, r16, 0
			addi r5, r17, 0
			addi r6, r18, 0
			subi r7, r21, 1
			br BinarySearch
			ret
		
		/* else if ( valueBeingSearchedFor > midValue ) */
		elifVbsfGtMv:
			/* BinarySearchC( arrayToSearchIn, valueBeingSearchedFor, midIndex+1, endIndex ); */
			addi r4, r16, 0
			addi r5, r17, 0
			addi r6, r18, 1
			addi r7, r21, 0
			br BinarySearch
			ret

