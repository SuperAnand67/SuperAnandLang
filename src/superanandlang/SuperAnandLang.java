package superanandlang;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.Charset;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.List;
import java.util.regex.*;
import superanandlang.Scanner;

public class SuperAnandLang {

    private final static String VERSION = "0.0.1";

    private static void runFile(String path) throws IOException{
        byte[] bytes = Files.readAllBytes(Paths.get(path));
        String line = new String(bytes, Charset.defaultCharset());
        run(line);
    }

    private static void runPrompt() throws IOException {
        BufferedReader reader = new BufferedReader(new InputStreamReader(System.in));

        System.out.println("Welcome to SuperAnandLang !");
        System.out.println("Version : " + VERSION);
        System.out.println("Type 'exit()' to Exit the Interpreter !");

        while(true){
            System.out.print(">> ");
            String line = reader.readLine();
            if (line == null || line.equals("exit()")) break;
            run(line);
        }
    }

    private static void run(String source) {
        Scanner scanner = new Scanner(source);

        List<Token> tokens = scanner.scanTokens();

        for (Token token : tokens) {
            System.out.println(token);
        }
    }

    public static void main(String[] args) throws IOException {
        if (args.length > 1) {
            System.out.println("Usage : sal [script]");
            System.exit(64);
        } else if (args.length == 1) {
            runFile(args[0]);
        } else {
            runPrompt();
        }
    }

    
}