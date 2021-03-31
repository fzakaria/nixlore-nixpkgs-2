From: "wereHamster" <wereHamster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Wed, 31 Mar 2021 07:37:16 +0000
Message-ID: <105026.c810847698@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-810847698
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks, that seems to work. I assume that eventually `--argstr system aarch64-darwin` will be the default on M1 and I won't need to specify it explicitly, right?
