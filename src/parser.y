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

  extern char *yytext;
  extern int yylineno;
  extern FILE *yyin;

%}

%union {
  int num;
  char *str;
  char op;
  float fval;
}

%token <num> NUMBER
%token <fval> FLOAT
%token <str> STRING ID
%token WHATIS BELIEVE EXIT INVALID GIVEME SUPPOSE OTHERWISE INCASEOF
%token INCREMENT DECREMENT
%token <op> UASSIGN

%type <num> expr term fact
%type <str> string

%destructor { free($$); } <str>

%start prog

%%

prog:
  stmt ';'
  | prog stmt ';'
  | EXIT'('')'  { printf("Kuro : Thanks for using SuperAnandLang !"); exit(0); }
  ;

stmt:
  output
  | declaration
  | assignment
  | unary
  | input
  ;

output:
  WHATIS expr { printf("%d\n",$2); }
  | WHATIS string  { printf("%s\n",$2); free($2); }
  | WHATIS FLOAT  { printf("%.4f\n",$2); }
  | WHATIS'!' expr { printf("%d",$3); }
  | WHATIS'!' string  { printf("%s",$3); free($3); }
  | WHATIS'!' FLOAT  { printf("%.4f",$3); }
  ;

input:
  GIVEME ID {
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
    free($2);
  }
  ;

declaration:
  BELIEVE ID '=' expr { if(!assign($2, $4, 1)) YYERROR; }
  | BELIEVE var { /* var handles the assignment */ }
  ;

var:
  ID  { if(!assign($1, 0, 0)) YYERROR; }
  | ID ',' var  { if(!assign($1, 0, 0)) YYERROR; }
  ;

assignment:
  ID '=' expr { if(!reassign($1,$3)) YYERROR; }
  | ID UASSIGN expr { if(!uassign($1, $2, $3)) YYERROR; }
  ;

unary:
  ID INCREMENT  { if(!unaryOp($1, 1)) YYERROR; }
  | ID DECREMENT { if(!unaryOp($1, -1)) YYERROR; }
  ;

string:
  STRING '+' string {
    char *temp = realloc($1,strlen($1) + strlen($3) + 1); 

    if(temp == NULL){
      free($1);
      free($3);
      YYNOMEM;
    }

    $$ = strcat(temp, $3);
    free($3);
  }
  | STRING '+' expr {
      char str[20];
      snprintf(str, sizeof(str), "%d", $3);
      char *temp = realloc($1,strlen($1) + strlen(str) + 1);
      $$ = strcat(temp, str);
  }
  | STRING  { $$ = $1; }
  ;

expr:
  expr '+' term { $$ = $1 + $3; }
  | expr '-' term { $$ = $1 - $3; }
  | term  { $$ = $1; }
  ;

term:
  term '*' fact { $$ = $1 * $3; }
  | term '/' fact { if($3 != 0) $$ = $1 / $3; else { yyerror("Divide By Zero Error !"); YYERROR; } }
  | fact  { $$ = $1; }
  ;

fact:
  '(' expr ')'  { $$ = $2; }
  | NUMBER  { $$ = $1; }
  | ID  {
    int i = search($1);

    if(i == -1){
      var_error($1);
      free($1);
      YYERROR;
    }

    if(!table[i].initialized){
      char error[200];
      sprintf(error, "Varible '%s' not initialized yet ",$1);
      yyerror(error);
      free($1);
      YYERROR;
    }
      
    $$ = table[i].value;
    free($1);
  }
  ;

%%

void yyerror(const char *s){
  fprintf(stderr, "Kuro: Hey, There is a Error at line %d: %s\n", yylineno, s);
}

void var_error(char *err){
  char error[200];
  sprintf(error, "Undefined Variable '%s'",err);
  yyerror(error);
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

  switch(op){
    case '+':
      insert(id, table[i].value + val);
      break;
    case '-':
      insert(id, table[i].value - val);
      break;
    case '*':
      insert(id, table[i].value * val);
      break;
    case '/':
      if(val != 0)
        insert(id, table[i].value / val);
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

int main(int argc, char *argv[]){

  if(argc > 1){

    yyin = fopen(argv[1], "r");

    if(!yyin){
      perror("Could Not Open File !\n");
      return 1;
    }
  }

  int result = yyparse();

  if(argc > 1)
    fclose(yyin);
  
  return result;
}