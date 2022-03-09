From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] README: white logo for dark mode
Date: Wed, 09 Mar 2022 22:11:48 +0000
Message-ID: <163407.rc823135282@nixpkgs.nixlore.dev>
In-Reply-To: <163407.patch.d73c0250ee00@nixpkgs.nixlore.dev>
References: <163407@nixpkgs.nixlore.dev> <163407.patch.d73c0250ee00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163407#discussion_r823135282
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/README.md b/README.md
> @@ -1,5 +1,10 @@
> 
> -  https://nixos.org/logo/nixos-hires.png <https://nixos.org/nixos>
> +  <a href="https://nixos.org#gh-light-mode-only">
> +    https://raw.githubusercontent.com/NixOS/nixos-homepage/master/logo/nixos-hires.png

```suggestion
    <img src="https://raw.githubusercontent.com/NixOS/nixos-homepage/master/logo/nixos-hires.png" width="500px" alt="NixOS logo"/>
```
