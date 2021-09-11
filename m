From: "jfaure" <jfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cangjie input with fcitx5
Date: Sat, 11 Sep 2021 19:34:21 +0000
Message-ID: <136117.c917465367@nixpkgs.nixlore.dev>
In-Reply-To: <136117@nixpkgs.nixlore.dev>
References: <136117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136117#issuecomment-917465367
X-GitHub-Login: jfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fctix5.addons = with pkgs; [ fcitx5-chinese-addons ];
does it.
I'm not sure why nix doesn't complain about nonsense settings here.
