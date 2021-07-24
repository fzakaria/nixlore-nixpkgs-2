From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-esr segfaults when playing media
Date: Sat, 24 Jul 2021 15:48:42 +0000
Message-ID: <121408.c886070916@nixpkgs.nixlore.dev>
In-Reply-To: <121408@nixpkgs.nixlore.dev>
References: <121408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121408#issuecomment-886070916
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's because `clang` and `rust` use different `llvm` versions
