CC = gcc
FLEX = flex
BISON = bison

TARGET = superanandlang
TEST_FILE ?= test.sal

SRC_DIR = src
BIN_DIR = bin

.SILENT:

.PHONY: all run clean repl

all: $(BIN_DIR)/$(TARGET)

$(SRC_DIR)/parser.tab.c $(SRC_DIR)/parser.tab.h &: $(SRC_DIR)/parser.y
	$(BISON) -d -o $(SRC_DIR)/parser.tab.c $(SRC_DIR)/parser.y

$(SRC_DIR)/lex.yy.c: $(SRC_DIR)/lexical.l $(SRC_DIR)/parser.tab.h
	$(FLEX) -o $(SRC_DIR)/lex.yy.c $(SRC_DIR)/lexical.l

$(BIN_DIR)/$(TARGET): $(SRC_DIR)/parser.tab.c $(SRC_DIR)/lex.yy.c $(SRC_DIR)/symbol.c $(SRC_DIR)/symbol.h
	$(CC) $(SRC_DIR)/parser.tab.c $(SRC_DIR)/lex.yy.c $(SRC_DIR)/symbol.c -o $@
	echo "Make : Build Successfully !"

run: all
	./$(BIN_DIR)/$(TARGET) $(TEST_FILE)

repl: all
	./$(BIN_DIR)/$(TARGET)

clean:
	rm -f $(SRC_DIR)/parser.tab.c $(SRC_DIR)/parser.tab.h $(SRC_DIR)/lex.yy.c
	rm -f $(BIN_DIR)/$(TARGET) 
	echo "Make : Cleaned Successfully !"