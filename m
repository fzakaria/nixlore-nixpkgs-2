From: "htkarabulut" <htkarabulut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: ni
Date: Sun, 16 Apr 2023 21:19:02 +0000
Message-ID: <226535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226535
X-GitHub-Login: htkarabulut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

use the right package manager

ni assumes that you work with lockfiles (and you should)

Before it runs, it will detect your yarn.lock / pnpm-lock.yaml / package-lock.json / bun.lockb to know current package manager (or packageManager field in your packages.json if specified), and runs the corresponding commands.

**Metadata**

* homepage URL: https://github.com/antfu/ni
* source URL: https://github.com/antfu/ni
* license: mit
* platforms: unix, linux, darwin (basically all platforms that nodejs works)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226535
