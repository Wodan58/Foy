#
#   module  : makefile
#   version : 1.8
#   date    : 12/12/26
#
.POSIX:
.SUFFIXES:

CC = gcc
CF = -O3 -Wall -Wextra -pedantic -Werror -Wno-unused-parameter
LF = -lm -lgc
CFLAGS = $(CF) -DCOMP="\"$(CF)\"" -DLINK="\"$(LF)\"" -DVERS="\"Release 1.0\""
HDRS = globals.h
OBJS = main.o scan.o symb.o read.o writ.o otab.o module.o save.o arty.o prog.o \
       parm.o undefs.o error.o

joy:	prep $(OBJS)
	$(CC) -o$@ $(OBJS) $(LF)

$(OBJS): $(HDRS)

prep:
	sh prim.sh .
	sh tabl.sh .

clean:
	rm -f *.o

.SUFFIXES: .c .o

.c.o:
	$(CC) $(CFLAGS) -c $<
