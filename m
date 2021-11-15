From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_13: fix cross-compilation
Date: Mon, 15 Nov 2021 23:42:34 +0000
Message-ID: <145250.c969442875@nixpkgs.nixlore.dev>
In-Reply-To: <145250@nixpkgs.nixlore.dev>
References: <145250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145250#issuecomment-969442875
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since is the same as LLVM 12 is using now, it makes sense to do it this way here as well. Hopefully someone is enthusiastic about debugging CMake down the line…
