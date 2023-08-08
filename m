From: "orowith2os" <orowith2os@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Buildstream (1 and 2)
Date: Tue, 08 Aug 2023 19:35:57 +0000
Message-ID: <248000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248000
X-GitHub-Login: orowith2os
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Buildstream is used by some projects, specifically freedesktop-sdk, to manage and keep things updated. There's currently no Nix package, so you have to resort to `pip install` or running another distribution's package (in e.g. Distrobox).

> BuildStream is a powerful software integration tool that allows developers to automate the integration of software components including operating systems, and to streamline the software development and production process.

* homepage URL: https://buildstream.build/
* source URL: https://github.com/apache/buildstream
* license: Apache 2.0
* platforms: Linux only, though other systems can use it via container images.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248000
