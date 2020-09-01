From: "AberDerBart" <AberDerBart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpdscheduler: init at 1.0.0, nixos/mpdscheduler: init
Date: Tue, 01 Sep 2020 07:22:02 +0000
Message-ID: <96838.rc480912538@nixpkgs.nixlore.dev>
In-Reply-To: <96838.rc480357631@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev> <96838.rc480357631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838#discussion_r480912538
X-GitHub-Login: AberDerBart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpdscheduler/default.nix b/pkgs/applications/audio/mpdscheduler/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "1fxc416h1hisf3rdnk3h488hbapkmdpxhladbc0v6spgp6ck9y6s";
> +  };
> +
> +  vendorSha256 = "19kxvgxx2cdgwpnqjkkfb0xw73hrf5h1486zfgyhpzm1r3rnwv0v";
> +
> +  goPackagePath = "github.com/AberDerBart/mpdscheduler";
> +
> +  meta = {

Sounds reasonable. Done.
