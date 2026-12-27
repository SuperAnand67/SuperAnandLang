%{
  #include <stdio.h>
  #include <stdlib.h>
  #include <string.h>
  #include "symbol.h"
  void yyerror(const char *s);
  int yylex(void);
  int assign(char *id, int val, int init);
  int reassign(char *id, int val);
  int unaryOp(char *id, int k);
  int uassign(char *id, char op, int val);
  void var_error(char *err);
  int get_var(char *id, int *out);

  int can_execute = 1;
  int branch_taken = 0;

  extern char *yytext;
  extern int yylineno;
  extern FILE *yyin;

  void print_prompt(void){
    if(yyin == stdin){
      printf(">> ");
      fflush(stdout);
    }
  }

  void print_help(void);

%}

%define parse.error verbose

%union {
  int num;
  char *str;
  char op;
  float fval;
}

%token <num> NUMBER
%token <fval> FLOAT
%token <str> STRING ID
%token WHATIS BELIEVE EXIT HELP INVALID GIVEME SUPPOSE IFNOT OTHERWISE INCASEOF ISIT
%token INCREMENT DECREMENT
%token <op> UASSIGN
%token LT GT LE GE NE EQ

%type <num> expr term fact unary cond opt_ln
%type <str> string

%destructor { free($$); } <str>

%start prog

%%

prog: %empty 
  | prog line
  ;

line:
  '\n'  { print_prompt(); }
  | stmt ';'
  | decision
  | EXIT '(' ')' '\n'  { printf("Kuro : Thanks for using SuperAnandLang !"); YYACCEPT; }
  | HELP '(' ')' {
    if(yyin == stdin)
      print_help();
    else{
      yyerror("help() is only available in interactive REPL mode");
      YYABORT;
    }
  }
  | stmt '\n' { 
    yyerror("You Missed a Semicolon at the end -> ';' "); 
    if (yyin == stdin) {
      print_prompt();
    } else {
      YYABORT;
      } 
    }
  | error '\n'  {
    if(yyin == stdin){
      yyerrok;
      print_prompt();
    }
    else
      YYABORT;
  }
  ;

stmt:
  output
  | declaration
  | assignment
  | unary_expr
  | input
  ;

opt_ln: %empty { $$ = 1; }
  | '!'   { $$ = 0;  }

output:
    WHATIS opt_ln expr  { if (can_execute) printf($2 ? "%d\n" : "%d", $3); }
  | WHATIS opt_ln string  { if (can_execute) printf($2 ? "%s\n" : "%s", $3); }
  | WHATIS opt_ln FLOAT  { if (can_execute) printf($2 ? "%.4f\n" : "%.4f", $3); }
  | WHATIS opt_ln cond  { if (can_execute) printf($2 ? "%d\n" : "%d", $3); }
  ;

input:
  GIVEME ID {
    if (can_execute) {
      int i = search($2);

      if(i == -1){
        var_error($2);
        free($2);
        YYERROR;
      }

      int x;
      
      if(scanf("%d",&x) != 1){
        yyerror("Invalid Integer Input !");
        free($2);
        YYERROR;
      }

      update($2, x);
    }
    free($2);
  }
  ;

opt_nl:
  %empty
  | opt_ln '\n'
  ;

decision:
  SUPPOSE'(' cond ')' {
    branch_taken = $3;
    can_execute = $3; 
  }  
  '{' block '}' optional { 
    can_execute = 1;
    branch_taken = 0;
  }
  ;

optional: %empty
  | opt_nl IFNOT '(' cond ')'  {
    if(!branch_taken && $4){
      can_execute = 1;
      branch_taken = 1;
    }
    else
      can_execute = 0;
  }
  '{' block '}' optional
  | opt_nl OTHERWISE { can_execute = !branch_taken; } '{' block '}'

block: %empty 
  | block stmt ';'
  | block '\n'
  | block decision
  ;

declaration:
    BELIEVE ID '=' expr { if (can_execute) {if(!assign($2, $4, 1)) YYERROR;} }
  | BELIEVE ID '=' '(' cond ')' { if(can_execute) {if(!assign($2, $5 ? 1 : 0, 1)) YYERROR;} }
  | BELIEVE var { /* var handles the assignment */ }
  ;

var:
  ID  { if (can_execute) { if(!assign($1, 0, 0)) YYERROR; } }
  | ID ',' var  { if (can_execute) {if(!assign($1, 0, 0)) YYERROR;} }
  ;

assignment:
  ID '=' expr { if (can_execute) {if(!reassign($1,$3)) YYERROR;} }
  | ID UASSIGN expr { if (can_execute) {if(!uassign($1, $2, $3)) YYERROR;} }
  ;

unary_expr:
  ID INCREMENT  { if (can_execute) {if(!unaryOp($1, 1)) YYERROR;} }
  | ID DECREMENT { if (can_execute) {if(!unaryOp($1, -1)) YYERROR;} }
  ;

string:
  STRING  { $$ = $1; }
  | string '+' STRING {
    char *temp = realloc($1,strlen($1) + strlen($3) + 1); 

    if(temp == NULL){
      free($1);
      free($3);
      YYNOMEM;
    }

    $$ = strcat(temp, $3);
    free($3);
  }
  | string '+' fact {
      char buf[32];
      snprintf(buf, sizeof(buf), "%d", $3);
      char *temp = realloc($1,strlen($1) + strlen(buf) + 1);
      if(!temp){ free($1); YYNOMEM; }
      $$ = strcat(temp, buf);
  }
  ;

cond:
    cond EQ expr  { $$ = ($1 == $3); }
  | cond NE expr  { $$ = ($1 != $3); }
  | cond LT expr  { $$ = ($1 < $3); }
  | cond GT expr  { $$ = ($1 > $3); }
  | cond LE expr  { $$ = ($1 <= $3); }
  | cond GE expr  { $$ = ($1 >= $3); }
  | expr          { $$ = $1; }
  ;

expr:
  expr '+' term { $$ = $1 + $3; }
  | expr '-' term { $$ = $1 - $3; }
  | term  { $$ = $1; }
  ;

term:
  term '*' unary { $$ = $1 * $3; }
  | term '/' unary { if($3 != 0) $$ = $1 / $3; else { yyerror("Divide By Zero Error !"); YYERROR; } }
  | unary  { $$ = $1; }
  ;

unary:
    '-' unary { $$ = -$2; }
  | fact      { $$ = $1; }

fact:
    '(' cond ')'  { $$ = $2; }
  | NUMBER  { $$ = $1; }
  | ID  {
    int val;

    if(!get_var($1, &val))
      YYERROR;

    $$ = val;
  }
  ;

%%

void yyerror(const char *s){
  fprintf(stderr, "Kuro [At line %d] : Hey, %s\n", yylineno, s);
}

void var_error(char *err){
  char error[200];
  sprintf(error, "Undefined Variable '%s'",err);
  yyerror(error);
}

int get_var(char *id, int *out){
  int i = search(id);

    if(i == -1){
      var_error(id);
      free(id);
      return 0;
    }

    if(!table[i].initialized){
      char error[200];
      sprintf(error, "Varible '%s' not initialized yet ",id);
      yyerror(error);
      free(id);
      return 0;
    }
      
    *out = table[i].value;
    return 1;
}

int reassign(char *id, int val){
  int index = search(id);

  if(index == -1){
    var_error(id);
    free(id);
    return 0;
  }

    update(id, val);
    free(id);
    return 1;
}

int unaryOp(char *id, int k){
  int i = search(id);

  if(i == -1){
    var_error(id);
    free(id);
    return 0;
  }

  if(!table[i].initialized){
    yyerror("Cannot increment/decrement an uninitialized variable");
    free(id);
    return 0;
  }
  
  reassign(id,table[i].value + k);

  return 1;

}

int assign(char *id, int val, int init){

  int index = search(id);

  if(index == -1){
    insert(id, val);

    index = search(id);
    table[index].initialized = init;
    free(id);
    return 1;
  }
  else{
    char error[200];
    sprintf(error, "'%s' already Declared - Remove 'believe' !",id);
    yyerror(error);
    free(id);
    return 0;
  }

  return 1;

}

int uassign(char *id, char op, int val){
  int i = search(id);

  if(i == -1){
    var_error(id);
    free(id);
    return 0;
  }

  if(!table[i].initialized){
    char error[200];
    sprintf(error, "'%s' is not initialized yet !",id);
    yyerror(error);
    free(id);
    return 0;
  }

  switch(op){
    case '+':
      update(id, table[i].value + val);
      break;
    case '-':
      update(id, table[i].value - val);
      break;
    case '*':
      update(id, table[i].value * val);
      break;
    case '/':
      if(val != 0)
        update(id, table[i].value / val);
      else{
        yyerror("Division by Zero Error !");
        free(id);
        return 0;
      }
      break;
  }

  free(id);
  return 1;
}

void print_help(void) {
  printf("\n--- SuperAnandLang Quick Help ---\n");
  
  printf("  believe x = 10;       Declare a variable\n");
  printf("  whatis x;             Print value with newline\n");
  printf("  whatis! x;            Print value without newline\n");
  printf("  giveme x;             Read integer input\n");
  printf("  suppose (cond) { }    Conditional block (if)\n");
  printf("  ifnot (cond) { }      Else-if branch\n");
  printf("  otherwise { }         Else branch\n");
  printf("  help()                Show this help message\n");
  printf("  exit()                Quit the REPL\n");
  printf("---------------------------------\n\n");
}

int main(int argc, char *argv[]){

  if(argc > 1){

    const char *filename = argv[1];
    size_t len = strlen(filename);

    if(len <= 4 || strcmp(filename + len - 4, ".sal") != 0){
      fprintf(stderr, "Kuro: Error - '%s' is not a valid .sal file!\n", filename);
      return 1;
    }

    yyin = fopen(filename, "r");

    if(!yyin){
      perror("Could Not Open File !");
      return 1;
    }
  }
  else if(argc == 1){
    printf("Welcome to SuperAnandLang !\n");
    printf("Version : 0.0.1\n");
    printf("\n");

    yyin = stdin;
    print_prompt();

  }

  int result = yyparse();

  if(yyin != stdin)
    fclose(yyin);
  
  return result;
}