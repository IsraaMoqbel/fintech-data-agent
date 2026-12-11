/**
 * Incremental NDJSON parser for streamed responses: feed it chunks as they
 * arrive; it calls `onValue` for every complete line and buffers the rest.
 */
export function createNdjsonParser<T>(onValue: (value: T) => void) {
  let buffer = "";
  const emitLine = (line: string) => {
    const trimmed = line.trim();
    if (trimmed) onValue(JSON.parse(trimmed) as T);
  };
  return {
    push(chunk: string) {
      buffer += chunk;
      let newline = buffer.indexOf("\n");
      while (newline !== -1) {
        emitLine(buffer.slice(0, newline));
        buffer = buffer.slice(newline + 1);
        newline = buffer.indexOf("\n");
      }
    },
    flush() {
      emitLine(buffer);
      buffer = "";
    },
  };
}

export const encodeNdjson = (value: unknown) => `${JSON.stringify(value)}\n`;
