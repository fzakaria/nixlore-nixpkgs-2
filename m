From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `~/.xsession` unless some other session type is explicitly enabled in `configuration.nix`
Date: Fri, 30 Sep 2022 12:16:56 +0000
Message-ID: <177555.c1263498702@nixpkgs.nixlore.dev>
In-Reply-To: <177555@nixpkgs.nixlore.dev>
References: <177555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177555#issuecomment-1263498702
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it's helpful, this is how I work around it: https://github.com/dwf/dotfiles/blob/master/nixos/modules/user-xsession.nix
