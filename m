From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] antlr4_11: init
Date: Mon, 03 Oct 2022 18:21:55 +0000
Message-ID: <191299.c1265852222@nixpkgs.nixlore.dev>
In-Reply-To: <191299@nixpkgs.nixlore.dev>
References: <191299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191299#issuecomment-1265852222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or changing `pkgs.antlr4` to point to ANTLR 4.11?

we should think about that and removing older versions.

> Would it be better to refactor all of the ANTLR packages first, and include those refactoring changes + the new version in this PR,

That would be really nice to reduce the code duplication.
