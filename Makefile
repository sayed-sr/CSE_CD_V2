# Makefile - Smart Home Automation Rule Engine

CC      = gcc
CFLAGS  = -w

TARGET  = smarthome

all: $(TARGET)

$(TARGET): lex.yy.c y.tab.c y.tab.h
	$(CC) $(CFLAGS) -o $(TARGET) y.tab.c lex.yy.c -lfl

y.tab.c y.tab.h: smarthome.y
	bison -d -o y.tab.c smarthome.y

lex.yy.c: smarthome.l y.tab.h
	flex -o lex.yy.c smarthome.l

run: $(TARGET)
	./$(TARGET) < input.txt

output: $(TARGET)
	./$(TARGET) < input.txt > output.txt

clean:
	rm -f $(TARGET) y.tab.c y.tab.h lex.yy.c

.PHONY: all run output clean
