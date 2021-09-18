From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autorestic: init at 1.2.0
Date: Sat, 18 Sep 2021 03:01:51 +0000
Message-ID: <138350.rc711430796@nixpkgs.nixlore.dev>
In-Reply-To: <138350.patch.fd010f6ba6c4@nixpkgs.nixlore.dev>
References: <138350@nixpkgs.nixlore.dev> <138350.patch.fd010f6ba6c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138350#discussion_r711430796
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/autorestic/default.nix b/pkgs/tools/backup/autorestic/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "yQgSJ0SQNWPMyrYn8rep+1b549HP8sOERh+kOiAK3+c=";
> +  };
> +
> +  vendorSha256 = "7648gAguqeqLKFS9xRcx20wpSLb+ykZ7rOqR5PKe71o=";
> +
> +  subPackages = [ "." ];
> +

this is the default
```suggestion
```
