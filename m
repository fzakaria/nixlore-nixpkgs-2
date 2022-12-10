From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] russ: init at unstable-2022-11-19
Date: Sat, 10 Dec 2022 14:54:56 +0000
Message-ID: <205478.rc1045095056@nixpkgs.nixlore.dev>
In-Reply-To: <205478.patch.9f345208434b@nixpkgs.nixlore.dev>
References: <205478@nixpkgs.nixlore.dev> <205478.patch.9f345208434b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205478#discussion_r1045095056
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/russ/default.nix b/pkgs/applications/networking/feedreaders/russ/default.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, stdenv
> +  # buildInputs

```suggestion
```
