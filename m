From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl: fix #243831
Date: Sun, 16 Jul 2023 19:25:18 +0000
Message-ID: <243838.c1637170921@nixpkgs.nixlore.dev>
In-Reply-To: <243838@nixpkgs.nixlore.dev>
References: <243838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243838#issuecomment-1637170921
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for tackling this!

1. A personal opinion that this would be better as a patch file. The patch can have more surrounding context and in some cases can warn us if upstream changes their code in such a way that requires updating it.

2. How difficult would it be to write a test that can check the output from the repro?
