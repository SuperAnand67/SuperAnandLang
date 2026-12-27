%{
    #include <stdio.h>
    #include <stdlib.h>
    #include <string.h>
    #include "parser.tab.h"
    #include "symbol.h"
    void yyerror(const char *s);
    char* parse_string(const char *str);
    
%}

%option noyywrap
%option yylineno

%x COMMENT

number  [0-9]+
float   [0-9]+\.[0-9]+
string  \"(\\.|[^\"\\])*\" 
id  [a-zA-Z][a-zA-Z0-9_]*

%%

"whatis"    { return WHATIS; }
"believe"   { return BELIEVE; }
"exit"      { return EXIT; }
"giveme"    { return GIVEME; }
"suppose"   { return SUPPOSE; }
"ifnot"     { return IFNOT; }
"otherwise" { return OTHERWISE; }
"incaseof"  { return INCASEOF; }
"isit"      { return ISIT; }
"help"      { return HELP; }

{number}   { yylval.num = atoi(yytext); return NUMBER; }
{float} { yylval.fval = atof(yytext); return FLOAT; }
{string}   { yylval.str = parse_string(yytext); return STRING; }
{id}    { yylval.str = strdup(yytext); return ID; }

[ \t\r]+  ;
\n  { return '\n'; }

"++"    { return INCREMENT; }
"--"    { return DECREMENT; }
"=="    { return EQ; }
"!="    { return NE; }
"<="    { return LE; }
">="    { return GE; }
"<"     { return LT; }
">"     { return GT; }

[+\-*/]=    { yylval.op = yytext[0]; return UASSIGN; }

[+\-*/();=,!{}]  { return *yytext; }

"$$".*  ;

"$" { BEGIN(COMMENT); }
<COMMENT>"$"    { BEGIN(INITIAL); }
<COMMENT>\n ;
<COMMENT>.  ;
<COMMENT><<EOF>>    { yyerror("Unclosed Comment !"); return INVALID; }

.   {   fprintf(stderr, "Invalid character: '%s' (ASCII: %d), line: %d\n",
            yytext, (unsigned char)yytext[0], yylineno); 
        yyerror("Invalid Syntax!");
        return INVALID; }

%%

char *parse_string(const char *str){

    char *str_out = malloc(strlen(str));
    int j = 0;

    for(int i = 1; str[i + 1] != '\0'; i++){
        if(str[i] == '\\'){
            i++;
            switch(str[i]){
                case 'n':
                    str_out[j++] = '\n';
                    break;
                case 't':
                    str_out[j++] = '\t';
                    break;
                case '"':
                    str_out[j++] = '"';
                    break;
                case '\\':
                    str_out[j++] = '\\';
                    break;
                default:
                    str_out[j++] = str[i];
                    break;
            }
        } else
            str_out[j++] = str[i];
    }

    str_out[j] = '\0';
    return str_out;
}
