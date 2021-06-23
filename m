From: "orthros" <orthros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunnyfetch: fix build of bunnyfetch
Date: Wed, 23 Jun 2021 18:26:12 +0000
Message-ID: <127936.rc657362627@nixpkgs.nixlore.dev>
In-Reply-To: <127936.rc657358743@nixpkgs.nixlore.dev>
References: <127936@nixpkgs.nixlore.dev> <127936.rc657358743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127936#discussion_r657362627
X-GitHub-Login: orthros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bunnyfetch/default.nix b/pkgs/tools/misc/bunnyfetch/default.nix
> @@ -2,25 +2,24 @@
> [...]
> -    owner = "Mewyuna";
> -    repo = pname;
> -    rev = "7bcc45fb590b37f410e60af893e679eb0729ecb1";
> -    sha256 = "1lgqrwmxdxd1d99rr0akydfwcsbcmz75fkbq9zrl842rksnp5q3r";
> +    owner = "Rosettea";
> +    repo = "bunnyfetch";
> +    rev = version;
> +    sha256 = "09wcffx6ak4djm2lrxq43n27p9qmczng4rf11qpwx3w4w67jvpz9";

Done
