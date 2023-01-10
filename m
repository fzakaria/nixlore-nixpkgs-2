From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdrangel: 7.8.3 -> 7.8.5
Date: Tue, 10 Jan 2023 14:20:06 +0000
Message-ID: <204571.rc1065841331@nixpkgs.nixlore.dev>
In-Reply-To: <204571.patch.683fb0185827@nixpkgs.nixlore.dev>
References: <204571@nixpkgs.nixlore.dev> <204571.patch.683fb0185827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204571#discussion_r1065841331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -42,13 +42,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "f4exb";
>      repo = "sdrangel";
>      rev = "v${version}";
> -    sha256 = "sha256-zP3Ic0mru0FcX7ZuE/IKGmHA596lq5Y1cWdBESzzU0U=";
> +    sha256 = "sha256-m5b51rR2l4EdF2kMogHIi1ojoy3UwuU0Q3pfB1ev300=";
>      fetchSubmodules = false;

```suggestion
```
that is the default
