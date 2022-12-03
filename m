From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer doesn't update nixpkgs flake input correctly
Date: Sat, 03 Dec 2022 15:16:08 +0000
Message-ID: <204292.c1336180963@nixpkgs.nixlore.dev>
In-Reply-To: <204292@nixpkgs.nixlore.dev>
References: <204292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204292#issuecomment-1336180963
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vote for removing the flake registry, it's an obscure (not properly documented/advertised) feature that users have little control over. Its interface is far less intuitive and discoverable compared to nix-channel.
