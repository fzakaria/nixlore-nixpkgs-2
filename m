From: "nuttycom" <nuttycom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim install fails on OSX due to path write failure
Date: Mon, 22 Aug 2022 20:08:32 +0000
Message-ID: <187908.c1222903910@nixpkgs.nixlore.dev>
In-Reply-To: <187908@nixpkgs.nixlore.dev>
References: <187908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187908#issuecomment-1222903910
X-GitHub-Login: nuttycom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered that the problem was that I was using an old version of `nix-env`.
