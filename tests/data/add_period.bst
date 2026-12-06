% add.period$ on strings ending in right braces, as BibTeX 0.99e writes them.
% A string of nothing but right braces gets a period, as ACM-Reference-Format
% (acmart) relies on.

ENTRY {} {} {}

FUNCTION {show} { "[" swap$ * "]" * write$ newline$ }

FUNCTION {test}
{ "" add.period$ show
  "}" add.period$ show
  "}}" add.period$ show
  "a}" add.period$ show
  "a.}" add.period$ show
  "a?}}" add.period$ show
  "{\em a}" add.period$ show
  "a!" add.period$ show
  "a" add.period$ show
}

READ

EXECUTE {test}
