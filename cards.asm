.data
	introduction:	.asciiz "Welcome to the Twenty-one number trick\nThis program will guess which number you are thinking about!\nThink of a number in the interval 1-21, and memorize it!"
	askColumn:	.asciiz "\n\nIn what column is your number (1,2,3): "
	invalid:	.asciiz "The number you input is invalid"
	presskey:	.asciiz "\n(Press any key to continue)"
	numberSelected: .asciiz "\n The number you selected was: "
	
	userColumn:	.word 0
	
	hand:		.word 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21
	
	columnNumber:	.asciiz "Col 1	Col 2	Col 3\n"
	
	newLine:	.asciiz	"\n"
	tab:		.asciiz	"\t"
	
	column1:	.word 0:7
	column2:	.word 0:7
	column3:	.word 0:7
	

.text
.globl main

# Java Implementation of main:
#	public static void main(String[] args){
#		print_welcome();
#		for(int i = 0; i < 3; i++){
#			put_cards_on_table();
#			print_cards_on_table();
#			get_column();
#			get_cards_from_table();
#		revealCard();

# This is the main loop of the program. It calls all the functions needed to perform the magic.
main:
	jal	print_welcome
	
	li 	s0,0
	_main_loop:
	jal	put_cards_on_table
	jal	print_cards_on_table
	jal	get_column
	jal	get_cards_from_table
	addi	s0,s0,1
	bgt	s0,2,_exit_main
	j	_main_loop
		
	_exit_main:	
	jal	reveal_card
	li	v0,10
	syscall


# Java Implementation	
#	public static void print_welcome(){
#		System.out.println(introduction)
#		System.out.println(presskey)
#		scanner.nextLine()
#		System.out.println()

# This function prints the introduction of the trick to the user
print_welcome:
	push	ra
	
	la 	a0, introduction
	li	v0,4
	syscall
	
	la 	a0, presskey
	li	v0,4
	syscall
	
	li	v0,12
	syscall
	
	la	a0,newLine
	li	v0,4
	syscall
	
	pop	ra
	jr	ra


# Java Implementation
#public static void putCardsOnTable() {
#        for (int i = 0; i < 21; i += 3) {
#            column1[i] = hand[i];
#            column2[i] = hand[i + 1];
#            column3[i] = hand[i + 2];
#            i++; }}

# This function puts the cards from the hand into the proper column array
put_cards_on_table:
	push 	ra
	push	s0
	push	s1
	
	la	t0,hand
	la	t1,column1
	la	t2,column2
	la	t3,column3
	
	li	s0,0		# Index of Hand
	li	s1,0		# Index of Columns
	
	# This loop moves every card in the hand to the proper columnn
	_top_loop:
	bge 	s0,21,_loop_exit
		
	li	t4,4		# Size of word
		
	mul	t5,s0,t4	# t5 = index of hand * size
	add 	t6,t0,t5	# address of hand(t6) = base address + (index * size)
		
	lw	t7,(t6)		# Load the card from the hand into t7
		
	mul	t5,s1,t4	# t5 = index of column 1 * size
	add	t6,t1,t5	# address of column 1 = base address + (index * size)
		
	sw	t7,(t6)
		
		
	addi 	s0,s0,1
		
	mul	t5,s0,t4	# t5 = index of hand * size
	add 	t6,t0,t5	# address of hand(t6) = base address + (index * size)
		
	lw	t7,(t6)		# Load the card from the hand into t7
		
	mul	t5,s1,t4	# t5 = index of column 2 * size
	add	t6,t2,t5	# address of column 2 = base address + (index * size)
		
	sw	t7,(t6)
		
		
	addi 	s0,s0,1
		
	mul	t5,s0,t4	# t5 = index of hand * size
	add 	t6,t0,t5	# address of hand(t6) = base address + (index * size)
		
	lw	t7,(t6)		# Load the card from the hand into t7
		
	mul	t5,s1,t4	# t5 = index of column 3 * size
	add	t6,t3,t5	# address of column 3 = base address + (index * size)
		
	sw	t7,(t6)
		
	addi	s1,s1,1
	addi	s0,s0,1
	j	_top_loop
	
	_loop_exit:
	pop	s1
	pop 	s0
	pop 	ra
	jr 	ra	

# Java Implementation
# public static void print_cards_on_table(){
#	System.out.println("Col 1\tCol2\tCol3\t");
#	for(int i = 0; i < 7; i++){
#		System.out.println(column1[i] + "\t" + column2[i] + "\t" + column3[i]);
#	}

# This function prints the cards from the columns onto the table for the user to see		
print_cards_on_table:
	push 	ra
	push	s0
	push	s1
	
	la	t0,column1
	la	t1,column2
	la	t2,column3
	
	la	a0,columnNumber
	li	v0,4
	syscall
	
	li	s0,0
	# This loop loops through each index in the columns
	_print_loop:
	beq	s0,7,_exit_print
		
	lw	a0,0(t0)
	li	v0,1
	syscall
		
	la	a0,tab
	li	v0,4
	syscall
		
	lw	a0,0(t1)
	li	v0,1
	syscall
		
	la	a0,tab
	li	v0,4
	syscall
		
	lw	a0,0(t2)
	li	v0,1
	syscall
	
	la	a0,newLine
	li	v0,4
	syscall
		
	# Moves to the next index	
	addi	t0,t0,4
	addi	t1,t1,4
	addi	t2,t2,4
	addi 	s0,s0,1
		
	j	_print_loop
	_exit_print:
	pop 	s1
	pop	s0
	pop	ra
	jr	ra

# Java Implementation
#	public static void get_column(){
#		while(true){
#			System.out.println(askColumn);
#			userColumn = scanner.nextInt();
#			if(userColumn > 0 && userColumn <= 3){
#				break
#			}
#			scanner.next()
#			System.out.println(invalid)

# Asks the user to provide the column there card is in and makes sure it is valid			
get_column:
	push 	ra
	
	_valid_column:
	la	a0,askColumn
	li	v0,4
	syscall
	
	li	v0,5
	syscall
	sw	v0,userColumn
	
	move	t0,v0
	
	# Checks if the column is <= 3
	ble	t0,3,_end
	
	_invalid:
	la	a0,invalid
	li	v0,4
	syscall
	
	j	_valid_column
	
	_end:
	# Checks is t0 <= 0
	blez	t0,_invalid
	pop 	ra
	jr 	ra

# Java Implementation:
#	public static void get_cards_from_table(){
#		int[] first,middle,last;
# 		if(userColumn == 1){
#       		first = column2; 
#			middle = column1; 
#			last = column3;
# 		}else if (userColumn == 2) {
#			first = column1; 
#			middle = column2; 
#			last = column3;
#       	 }else {
#            		first = column1; 
#			middle = column3; 
#			last = column2;
#		}
#		int handIndex = 0;
#        	for(int i = 0; i < 7; i++){
#		 	hand[handIndex] = first[i];
#			handIndex++
#        	for(int i = 0; i < 7; i++){
#			hand[handIndex] = middle[i];
#			handIndex++
#		for(int i = 0; i < 7; i++){
#			hand[handIndex] = middle[i];
#			handIndex++

# Picks up the cards from the table in the proper order making sure the middle column has the user's card
get_cards_from_table:
	push	ra
	push	s0
	push 	s1
	
	la	t0,hand
	
	lw	t4,userColumn
	
	li	s0,1
	
	# Checks to see which column the user chose
	li    t5,1
    	beq   t4,t5, _col1_chosen
		
   	li    t5,2
    	beq   t4,t5, _col2_chosen
		
	_col3__chosen:
	la	t1,column1
	la	t2,column3	# Middle Column
	la	t3,column2
	j	_return_cards
	
	_col2_chosen:
	la	t1,column1
	la	t2,column2	# Middle Column
	la	t3,column3
	j 	_return_cards
	
	_col1_chosen:
	la	t1,column2
	la	t2,column1	# Middle Column
	la	t3,column3
	
	_return_cards:         
   
    	li    s1, 0		# Counter for cards per row
	
	# Moves first column cards into the hand
	_copy1_:
	lw	t4,(t1)
	sw	t4,(t0)
	
	addi	t1,t1,4
	addi	t0,t0,4
	addi	s1,s1,1
	
	blt	s1,7,_copy1_
	
	li	s1,0
	
	# Moves the middle column cards into the hand
	_copy2_:
	lw	t4,(t2)
	sw	t4,(t0)
	
	addi	t2,t2,4
	addi	t0,t0,4
	addi	s1,s1,1
	
	blt	s1,7,_copy2_
	
	li	s1,0
	
	# Moves the last remaining cards into the hand
	_copy3_:
	lw	t4,(t3)
	sw	t4,(t0)
	
	addi	t3,t3,4
	addi	t0,t0,4
	addi	s1,s1,1
	
	blt	s1,7,_copy3_
	
	pop	s1
	pop 	s0
	pop	ra
	jr	ra

# Java Implementation:
# public void reveal_card {
# 	System.out.println("The number you selected was " + hand[10]);
# This function reveals the card the user selected at the beginnning by returning the value at index 10
reveal_card:
	push	ra
	
	la	a0,numberSelected
	li	v0,4
	syscall
	
	la	t0,hand
	
	# Moves to index 10 which is where the card is
	lw	a0,40(t0)
	li	v0,1
	syscall
	
	pop	ra
	jr	ra
