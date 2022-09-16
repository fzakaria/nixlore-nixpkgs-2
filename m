From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simg2img: Add support for darwin platforms
Date: Fri, 16 Sep 2022 17:51:28 +0000
Message-ID: <191518.c1249642342@nixpkgs.nixlore.dev>
In-Reply-To: <191518@nixpkgs.nixlore.dev>
References: <191518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191518#issuecomment-1249642342
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @zhaofengli for helping me test and educating me about how my original patch (substituteInPlace `g++` to `/usr/bin/g++`) breaks the sandbox builds.
