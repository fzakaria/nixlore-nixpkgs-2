From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndpi: 3.4 -> 4.0
Date: Sat, 21 Aug 2021 11:38:24 +0000
Message-ID: <134234.rc693343994@nixpkgs.nixlore.dev>
In-Reply-To: <134234.rc693246362@nixpkgs.nixlore.dev>
References: <134234@nixpkgs.nixlore.dev> <134234.rc693246362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134234#discussion_r693343994
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndpi/default.nix b/pkgs/development/libraries/ndpi/default.nix
> @@ -1,22 +1,31 @@
> [...]
>      rev = version;
> -    sha256 = "0xjh9gv0mq0213bjfs5ahrh6m7l7g99jjg8104c0pw54hz0p5pq1";
> +    sha256 = "0snzvlracc6s7r2pgdn0jqcc7nxjxzcivsa579h90g5ibhhplv5x";
>    };
>  
>    configureScript = "./autogen.sh";
>  
>    nativeBuildInputs = [which autoconf automake libtool];

:shrug: sure
