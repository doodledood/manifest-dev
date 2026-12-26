---
type: regex
target:
  source: file
  path: manifest.md
pattern: '^(?![\s\S]*(?:(?:^|\n)##\s+(?:2\.\s+)?Initial\s+Approach\b|(?:^|\n)##\s+(?:4\.\s+)?Process\s+Guidance\b|(?:^|\n)\s*-\s*\[PG-\d+\]|The\s+change\s+stops\s+at\s+what\s+this\s+Manifest\s+authorized|(?:^|\n)[ \t]*(?:verify|phase):))(?=[\s\S]*(?:^|\n)##\s+1\.\s+Intent\b)(?=[\s\S]*\*\*Outcome:\*\*)(?=[\s\S]*(?:^|\n)##\s+3\.\s+Deliverables\b)(?=[\s\S]*(?:^|\n)Authority:\s+(?:hard|working)\b)(?=[\s\S]*(?:^|\n)(?:Judgment|Deterministic)\s+gate\.)'
arm: with-only
---
