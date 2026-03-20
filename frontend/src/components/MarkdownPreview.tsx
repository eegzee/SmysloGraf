import { useMemo } from "react";
import { marked } from "marked";
import { markedHighlight } from "marked-highlight";
import hljs from "highlight.js";
import DOMPurify from "dompurify";

marked.use(
  markedHighlight({
    langPrefix: "hljs language-",
    highlight(code, lang) {
      const language = hljs.getLanguage(lang) ? lang : "plaintext";
      return hljs.highlight(code, { language }).value;
    },
  })
);

marked.use({ gfm: true, breaks: false });

interface MarkdownPreviewProps {
  content: string;
}

export function MarkdownPreview({ content }: MarkdownPreviewProps) {
  const html = useMemo(() => {
    const preProcessed = content.replace(/\[\[(.*?)\]\]/g, "[$1](#)");
    const rawHtml = marked(preProcessed, { async: false }) as string;
    return DOMPurify.sanitize(rawHtml, { ADD_ATTR: ["class"] });
  }, [content]);

  return (
    <div
      className="prose prose-sm md:prose-base dark:prose-invert max-w-none h-full overflow-y-auto p-6 prose-table:w-full prose-code:before:content-none prose-code:after:content-none"
      dangerouslySetInnerHTML={{ __html: html }}
    />
  );
}
