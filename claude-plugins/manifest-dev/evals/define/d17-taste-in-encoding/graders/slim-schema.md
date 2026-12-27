---
type: regex
target:
  source: file
  path: manifest.md
pattern: '^(?![\s\S]*(?:(?:^|\n)##\s+(?:\d+\.\s+)?Initial\s+Approach\b|(?:^|\n)##\s+(?:\d+\.\s+)?Process\s+Guidance\b|(?:^|\n)##\s+3\.\s+Global\s+Invariants\b|(?:^|\n)##\s+(?:5|6)\.\s+Known\s+Assumptions\b|(?:^|\n)##\s+6\.\s+Deliverables\b|(?:^|\n)\s*-\s*\[PG-\d+\]|The\s+change\s+stops\s+at\s+what\s+this\s+Manifest\s+authorized|(?:^|\n)[ \t]*(?:verify|phase):))(?=[\s\S]*(?:^|\n)##\s+1\.\s+Intent\b)(?=[\s\S]*\*\*Outcome:\*\*)(?=[\s\S]*(?:^|\n)##\s+3\.\s+Deliverables\b)(?=[\s\S]*(?:^|\n)Authority:\s+(?:hard|working)\b)(?=[\s\S]*(?:^|\n)(?:Judgment|Deterministic)\s+gate\.)'
arm: with-only
---
