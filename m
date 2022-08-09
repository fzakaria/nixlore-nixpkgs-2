From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: The Nu Html Checker (v.Nu)
Date: Tue, 09 Aug 2022 21:30:33 +0000
Message-ID: <185842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185842
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> The Nu Html Checker (v.Nu) helps you [catch unintended mistakes in your HTML, CSS, and SVG](https://validator.w3.org/nu/about.html#why-validate). It enables you to [batch-check documents from the command line](https://validator.github.io/validator/#usage) and from other scripts/apps, and to [deploy your own instance of the checker as a service](https://validator.github.io/validator/#standalone) (like [validator.w3.org/nu](https://validator.w3.org/nu/)).

**Metadata**

* homepage URL: https://github.com/validator/validator
* source URL: https://github.com/validator/validator
* license: mit
* platforms: anything that runs Java

nixpkgs already has `html5validator` (https://github.com/svenkreiss/html5validator), which bundles a vnu.jar in its own repo; it is not built from source.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185842
