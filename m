From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ursadb: 1.2.0 -> 1.5.0
Date: Mon, 28 Nov 2022 17:34:35 +0000
Message-ID: <202613.rc1033841551@nixpkgs.nixlore.dev>
In-Reply-To: <202613.rc1032955438@nixpkgs.nixlore.dev>
References: <202613@nixpkgs.nixlore.dev> <202613.rc1032955438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202613#discussion_r1033841551
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ursadb/default.nix b/pkgs/servers/ursadb/default.nix
> @@ -1,40 +1,31 @@
> [...]
>      cmake
>    ];
>  
> -  buildInputs = [
> -    zeromq
> -    cppzmq
> -  ];
> -

👍
