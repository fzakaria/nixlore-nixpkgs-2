From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] consul: 1.8.5 -> 1.8.6
Date: Wed, 25 Nov 2020 22:10:32 +0000
Message-ID: <104916.rc530667894@nixpkgs.nixlore.dev>
In-Reply-To: <104916.rc530647409@nixpkgs.nixlore.dev>
References: <104916@nixpkgs.nixlore.dev> <104916.rc530647409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104916#discussion_r530667894
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoModule rec {
>    pname = "consul";
> -  version = "1.8.0";

it should, i forgot about it when editing the commit
