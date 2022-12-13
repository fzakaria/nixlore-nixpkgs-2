From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openjdk*: disable openjfx by default; openjfx*: add with{Media,Webkit} options
Date: Tue, 13 Dec 2022 15:58:07 +0000
Message-ID: <205059.c1348880732@nixpkgs.nixlore.dev>
In-Reply-To: <205059@nixpkgs.nixlore.dev>
References: <205059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205059#issuecomment-1348880732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * This will make everything more consistent with out Darwin packages (that disable `openjfx` by default in all versions)

Using meta.availableOn is no that nice anyway.

---

So what about GTK2 and GTK3? Do we really need both?
