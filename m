From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-cjk: use sparse checkouts for smaller downloads
Date: Sun, 30 Jan 2022 00:20:40 +0000
Message-ID: <156342.rc795107349@nixpkgs.nixlore.dev>
In-Reply-To: <156342.rc790330641@nixpkgs.nixlore.dev>
References: <156342@nixpkgs.nixlore.dev> <156342.rc790330641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156342#discussion_r795107349
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -96,6 +97,23 @@ let
>          maintainers = with maintainers; [ mathnerd314 emily ];
>        };
>      };

That's ok (sorry for the late response)
