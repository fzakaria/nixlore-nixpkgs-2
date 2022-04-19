From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling Clang_12 for aarch64
Date: Tue, 19 Apr 2022 18:53:25 +0000
Message-ID: <140813.c1102978790@nixpkgs.nixlore.dev>
In-Reply-To: <140813@nixpkgs.nixlore.dev>
References: <140813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140813#issuecomment-1102978790
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The eval failure is at least fixed, but it's gonna be a while before I can report back on if it builds properly. Also building clang_14 while I'm at it.

Clang_14 built properly, for some reason I'm having trouble fetching llvm-12.0.1-dev from the cache so clang_12 is stuck.
