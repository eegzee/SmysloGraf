import { useEffect, useRef } from "react";
import { EditorState, Extension } from "@codemirror/state";
import {
  EditorView,
  keymap,
  Decoration,
  DecorationSet,
  MatchDecorator,
  ViewPlugin,
  ViewUpdate,
  highlightActiveLine,
} from "@codemirror/view";
import { defaultKeymap, history, historyKeymap } from "@codemirror/commands";
import { markdown, markdownLanguage } from "@codemirror/lang-markdown";
import { languages } from "@codemirror/language-data";
import {
  syntaxHighlighting,
  HighlightStyle,
  bracketMatching,
} from "@codemirror/language";
import { tags } from "@lezer/highlight";
import { oneDark } from "@codemirror/theme-one-dark";
import { useTheme } from "@/hooks/use-theme";

const lightMarkdownHighlight = HighlightStyle.define([
  { tag: tags.heading1, fontSize: "1.5em", fontWeight: "700", color: "hsl(var(--foreground))" },
  { tag: tags.heading2, fontSize: "1.3em", fontWeight: "700", color: "hsl(var(--foreground))" },
  { tag: tags.heading3, fontSize: "1.15em", fontWeight: "600", color: "hsl(var(--foreground))" },
  { tag: tags.heading4, fontWeight: "600", color: "hsl(var(--foreground))" },
  { tag: tags.strong, fontWeight: "700" },
  { tag: tags.emphasis, fontStyle: "italic" },
  { tag: tags.strikethrough, textDecoration: "line-through" },
  { tag: tags.link, color: "hsl(var(--primary))", textDecoration: "underline" },
  { tag: tags.url, color: "hsl(var(--primary))" },
  { tag: tags.monospace, fontFamily: "monospace", color: "#c7254e" },
  { tag: tags.quote, color: "hsl(var(--muted-foreground))", fontStyle: "italic" },
  { tag: tags.meta, color: "hsl(var(--muted-foreground))" },
  { tag: tags.processingInstruction, color: "hsl(var(--muted-foreground))" },
  { tag: tags.comment, color: "#6a737d", fontStyle: "italic" },
  { tag: tags.string, color: "#1e7a1e" },
  { tag: tags.keyword, color: "#c53030", fontWeight: "bold" },
  { tag: tags.typeName, color: "#1a4b8c" },
  { tag: tags.number, color: "#c05800" },
  { tag: tags.operator, color: "#555" },
  { tag: tags.punctuation, color: "hsl(var(--muted-foreground))" },
  { tag: tags.function(tags.variableName), color: "#1a4b8c" },
  { tag: tags.variableName, color: "#1a4b8c" },
  { tag: tags.separator, color: "hsl(var(--muted-foreground))" },
  { tag: tags.atom, color: "#c05800" },
]);

const lightTheme = EditorView.theme({
  "&": {
    color: "hsl(var(--foreground))",
    backgroundColor: "hsl(var(--background))",
    height: "100%",
  },
  ".cm-content": { caretColor: "hsl(var(--foreground))", fontFamily: "inherit", fontSize: "0.9375rem", lineHeight: "1.7" },
  ".cm-cursor": { borderLeftColor: "hsl(var(--foreground))" },
  ".cm-activeLine": { backgroundColor: "hsl(var(--muted) / 0.4)" },
  ".cm-activeLineGutter": { backgroundColor: "hsl(var(--muted) / 0.4)" },
  ".cm-selectionBackground, ::selection": { backgroundColor: "hsl(var(--primary) / 0.2)" },
  ".cm-focused .cm-selectionBackground": { backgroundColor: "hsl(var(--primary) / 0.25)" },
  ".cm-line": { padding: "0 12px" },
  ".cm-scroller": { overflow: "auto", fontFamily: "inherit" },
  ".cm-gutters": { display: "none" },
});

interface CodeMirrorEditorProps {
  initialValue: string;
  onChange: (val: string) => void;
  onSave?: () => void;
  existingNotes: string[];
}

export function CodeMirrorEditor({
  initialValue,
  onChange,
  onSave,
  existingNotes,
}: CodeMirrorEditorProps) {
  const editorRef = useRef<HTMLDivElement>(null);
  const viewRef = useRef<EditorView | null>(null);
  const { theme } = useTheme();

  const getWikiLinkPlugin = (notesList: string[]) => {
    const wikiLinkDecorator = new MatchDecorator({
      regexp: /\[\[(.*?)\]\]/g,
      decoration: (match) => {
        const title = match[1];
        const exists = notesList.includes(title);
        return Decoration.mark({
          class: exists ? "cm-wiki-link-valid" : "cm-wiki-link-invalid",
          attributes: {
            title: exists ? `Go to ${title}` : `Note '${title}' not found`,
          },
        });
      },
    });

    return ViewPlugin.fromClass(
      class {
        decorations: DecorationSet;
        constructor(view: EditorView) {
          this.decorations = wikiLinkDecorator.createDeco(view);
        }
        update(update: ViewUpdate) {
          if (update.docChanged || update.viewportChanged) {
            this.decorations = wikiLinkDecorator.updateDeco(update, this.decorations);
          }
        }
      },
      { decorations: (v) => v.decorations }
    );
  };

  useEffect(() => {
    if (!editorRef.current) return;

    const customKeymap = keymap.of([
      ...defaultKeymap,
      ...historyKeymap,
      {
        key: "Mod-s",
        preventDefault: true,
        run: () => {
          if (onSave) onSave();
          return true;
        },
      },
    ]);

    const extensions: Extension[] = [
      history(),
      customKeymap,
      markdown({ base: markdownLanguage, codeLanguages: languages }),
      EditorView.updateListener.of((update) => {
        if (update.docChanged) {
          onChange(update.state.doc.toString());
        }
      }),
      EditorView.lineWrapping,
      EditorView.contentAttributes.of({ spellcheck: "true" }),
      highlightActiveLine(),
      bracketMatching(),
      getWikiLinkPlugin(existingNotes),
    ];

    if (theme === "dark") {
      extensions.push(oneDark);
    } else {
      extensions.push(lightTheme);
      extensions.push(syntaxHighlighting(lightMarkdownHighlight));
    }

    const state = EditorState.create({
      doc: initialValue,
      extensions,
    });

    const view = new EditorView({
      state,
      parent: editorRef.current,
    });

    viewRef.current = view;

    return () => {
      view.destroy();
      viewRef.current = null;
    };
  }, [theme, existingNotes]);

  useEffect(() => {
    if (viewRef.current) {
      const currentValue = viewRef.current.state.doc.toString();
      if (initialValue !== currentValue) {
        viewRef.current.dispatch({
          changes: { from: 0, to: currentValue.length, insert: initialValue },
        });
      }
    }
  }, [initialValue]);

  return <div ref={editorRef} className="h-full w-full bg-background text-foreground" />;
}
