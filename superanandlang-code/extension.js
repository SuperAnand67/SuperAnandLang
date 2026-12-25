const vscode = require('vscode');

const KEYWORDS = [
  { label: 'whatis',    detail: 'Print value with newline',     doc: 'Outputs an expression, string, or float. Use `whatis!` to skip the newline.' },
  { label: 'believe',   detail: 'Declare a variable',           doc: 'Declares one or more integer variables: `believe x = 10;` or `believe a, b;`' },
  { label: 'giveme',    detail: 'Read integer input',           doc: 'Reads an integer from stdin into an existing variable: `giveme x;`' },
  { label: 'suppose',   detail: 'Conditional block (if)',       doc: 'Executes a block when the condition is true.' },
  { label: 'ifnot',     detail: 'Else-if conditional branch',   doc: 'Alternative condition checked if previous `suppose` / `ifnot` failed.' },
  { label: 'otherwise', detail: 'Fallback branch (else)',       doc: 'Runs when all preceding `suppose` / `ifnot` conditions are false.' },
  { label: 'exit',      detail: 'Exit REPL',                    doc: 'Usage: `exit()`' }
];

function activate(context) {
  // 1. Keyword Autocomplete
  const completionProvider = vscode.languages.registerCompletionItemProvider(
    'superanandlang-code',
    {
      provideCompletionItems() {
        return KEYWORDS.map((kw) => {
          const item = new vscode.CompletionItem(kw.label, vscode.CompletionItemKind.Keyword);
          item.detail = kw.detail;
          item.documentation = new vscode.MarkdownString(kw.doc);
          return item;
        });
      }
    }
  );

  // 2. Bonus: Simple snippet suggestions (type "sup" -> full suppose block!)
  const snippetProvider = vscode.languages.registerCompletionItemProvider(
    'superanandlang-code',
    {
      provideCompletionItems() {
        const supposeSnippet = new vscode.CompletionItem('suppose-block', vscode.CompletionItemKind.Snippet);
        supposeSnippet.insertText = new vscode.SnippetString(
          'suppose (${1:cond}) {\n\t$0\n} otherwise {\n\t\n}'
        );
        supposeSnippet.detail = 'suppose / otherwise block';
        return [supposeSnippet];
      }
    }
  );

  // 3. Hover Documentation
  const hoverProvider = vscode.languages.registerHoverProvider('superanandlang', {
    provideHover(document, position) {
      const range = document.getWordRangeAtPosition(position);
      const word = document.getText(range);
      const kw = KEYWORDS.find((k) => k.label === word);
      if (kw) {
        return new vscode.Hover(new vscode.MarkdownString(`**${kw.label}** — ${kw.doc}`));
      }
    }
  });

  context.subscriptions.push(completionProvider, snippetProvider, hoverProvider);
}

function deactivate() {}

module.exports = { activate, deactivate };
