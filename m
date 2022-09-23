From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux: init at 0.15.0
Date: Fri, 23 Sep 2022 15:38:13 +0000
Message-ID: <192616.rc978813537@nixpkgs.nixlore.dev>
In-Reply-To: <192616.patch.4bdd6b834d7a@nixpkgs.nixlore.dev>
References: <192616@nixpkgs.nixlore.dev> <192616.patch.4bdd6b834d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192616#discussion_r978813537
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/lux/default.nix b/pkgs/tools/video/lux/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "iawia002";
> +    repo = "lux";
> +    rev = "v${version}";
> +    sha256 = "sha256-fZR+Q0duITZq3Ynr2WTZAhDnmEkXrT2gXUlpuN0+aFo=";
> +  };
> +
> +  buildInputs = [ ffmpeg ];
> +

```suggestion
```
