"""Project only reviewed staff article narration. Leave credits, images and quotes out."""
from html.parser import HTMLParser
import re

class Article(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.div_depth = 0
        self.body_depth = None
        self.paragraph = None
        self.body = []
        self.authors = []

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag == "meta" and attrs.get("name", "").lower() == "author":
            self.authors.append(attrs.get("content",""))
        if tag == "div":
            self.div_depth += 1
            if "wsw" in attrs.get("class","").split() and self.body_depth is None:
                self.body_depth = self.div_depth
        if self.body_depth is not None and tag == "p":
            self.paragraph = []

    def handle_data(self, value):
        if self.paragraph is not None:
            self.paragraph.append(value)

    def handle_endtag(self, tag):
        if tag == "p" and self.paragraph is not None:
            text = " ".join("".join(self.paragraph).split())
            if text: self.body.append(text)
            self.paragraph = None
        if tag == "div":
            if self.body_depth == self.div_depth:
                self.paragraph = self.body_depth = None
            self.div_depth -= 1

def paragraphs(html, approved_authors, reporting_evidence):
    parser = Article()
    parser.feed(html)
    parser.close()
    if sorted(parser.authors) != sorted(approved_authors):
        raise ValueError("article byline no longer matches reviewed attribution")
    if not any(reporting_evidence in paragraph for paragraph in parser.body):
        raise ValueError("original reporting credit missing")
    # Check credits across the whole article, including paragraphs excluded below.
    combined = " ".join(parser.body)
    if re.search(r"\b(Reuters|Associated Press|Agence France.Presse|AFP)\b|\bAP\b",combined):
        raise ValueError("third-party wire credit in article")
    kept = [p for p in parser.body if not any(c in p for c in '“”«»"') and len(p.split()) >= 5]
    if not kept:
        raise ValueError("no reviewed narration")
    return kept
