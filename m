From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, clang-tools: move libcxx before cflags
Date: Sat, 27 Aug 2022 00:48:57 +0000
Message-ID: <185569.c1229074438@nixpkgs.nixlore.dev>
In-Reply-To: <185569@nixpkgs.nixlore.dev>
References: <185569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185569#issuecomment-1229074438
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `xcbuild` also succeeded on `aarch64-darwin` using the previous commit. Sandboxing was also required to get `dejagnu` to build.
