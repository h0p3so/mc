objs  = mc.o text.o globl.o buffer.o morse.o
flags =
std   =
as    = as
exe   = mc

all: $(exe)

$(exe): $(objs)
	ld	-o $(exe) $(objs)
%.o: %.asm
	$(as)	-c $< -o $@ $(flags) $(std)
clean:
	rm	-rf $(objs) $(exe)
