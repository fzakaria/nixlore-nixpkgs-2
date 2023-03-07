From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: Prefer lib.getExe over unwrapped ShellChecked
Date: Tue, 07 Mar 2023 19:07:46 +0000
Message-ID: <219860.c1458683187@nixpkgs.nixlore.dev>
In-Reply-To: <219860@nixpkgs.nixlore.dev>
References: <219860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219860#issuecomment-1458683187
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/205874

> writeShellApplication does not need shellcheck docs

> it takes ~1 hour to compile the dependencies of pandoc on r9 5900x because haskell is so slow

(git blame or `git log -p -M --follow --stat --` btw
