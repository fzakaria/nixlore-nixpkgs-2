From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: update llvm on darwin to current
Date: Fri, 19 Mar 2021 02:15:11 +0000
Message-ID: <116700.c802468414@nixpkgs.nixlore.dev>
In-Reply-To: <116700@nixpkgs.nixlore.dev>
References: <116700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116700#issuecomment-802468414
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mid opening a PR to staging with your proposed fix? There's too much stuff to rebuild on top of `staging` for me, and my old `x86_64-darwin` machine will take ages to do it.

It also doesn't seem strictly related to Rust if LLVM itself is broken in `staging`.
