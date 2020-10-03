From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: fix cross, enable ppc64le
Date: Sat, 03 Oct 2020 23:44:31 +0000
Message-ID: <99511.c703178040@nixpkgs.nixlore.dev>
In-Reply-To: <99511@nixpkgs.nixlore.dev>
References: <99511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99511#issuecomment-703178040
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I think this needs more work. This is able to cross-build a native go compiler, but breaks when trying to build a cross-compiler.
