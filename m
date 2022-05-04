From: "ylixir" <ylixir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sumneko-lua-language-server fails to build in nixos-nightly
Date: Wed, 04 May 2022 12:41:33 +0000
Message-ID: <171108.c1117266909@nixpkgs.nixlore.dev>
In-Reply-To: <171108@nixpkgs.nixlore.dev>
References: <171108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171108#issuecomment-1117266909
X-GitHub-Login: ylixir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was broken for me as well on wsl (worked fine in darwin). i just updated to head today and now it works (in wsl anyhow). not sure why, there was no changes in the sumneko package
