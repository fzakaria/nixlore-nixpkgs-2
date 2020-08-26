From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docs: dockerTools
Date: Wed, 26 Aug 2020 22:01:35 +0000
Message-ID: <96411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96411
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/5622b6b6feb669edc227aaf000413d5b593d4051/doc/builders/images/dockertools.xml#L291

What exactly is a closure? Is it the whole of `${pkgs.hello}` or only the binary `${pkgs.hello}/bin/hello`?

It goes on

> This allows you to make very simple Docker images with very little code. 

But this is still not unambigous.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96411
