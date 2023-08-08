From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: pdf-sign
Date: Tue, 08 Aug 2023 18:53:04 +0000
Message-ID: <247987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247987
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

From the project page:

A tool to sign PDF files with Linux support.

*Why*

There appears to be a lack of applications that run on Linux and allow for attaching free-hand signatures to PDF files in a good way.

(Non-)alternatives include:

Xournal and Xournal++: Allows free-hand annotations but not saving those for later use. Allows inserting images and .pdf files but will rasterize them rather than retain the vector graphics, resulting in lower quality.
LibreOffice Draw: Allows inserting images and .pdf files but will rasterize them rather than retain the vector graphics, resulting in lower quality.
Okular: Allows free-hand annotations but not saving those for later use. Allows inserting custom saved stamps, but these will not be visible in other PDF readers.
Evince: Allows certain kinds of annotations, but nothing that can look like a free-hand signature.
pdftk, Ghostscript, and other command-line tools: Allows superimposing .pdf files, but not interactively selecting where.

**Metadata**

* homepage URL: https://github.com/svenssonaxel/pdf-sign
* source URL: https://github.com/svenssonaxel/pdf-sign/blob/master/pdf-sign
* license: MIT
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247987
