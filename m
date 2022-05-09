From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uxplay: 1.50 -> 1.52
Date: Mon, 09 May 2022 09:42:46 +0000
Message-ID: <172145.rc867829417@nixpkgs.nixlore.dev>
In-Reply-To: <172145.rc867826700@nixpkgs.nixlore.dev>
References: <172145@nixpkgs.nixlore.dev> <172145.rc867826700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172145#discussion_r867829417
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/uxplay/default.nix b/pkgs/servers/uxplay/default.nix
> @@ -14,23 +14,15 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-43BCpYh0XtsnI064/ddcz2/Imj399g+bxLlT0BpqLMI=";
> +    sha256 = "sha256-2wPUG50fbXLg6w2Rni3NyeiCyUNPcOvxvqopD9QZJaQ=";
>    };
>  
> -  patches = [
> -    # https://github.com/FDH2/UxPlay/issues/91
> -    (fetchpatch {

Done
