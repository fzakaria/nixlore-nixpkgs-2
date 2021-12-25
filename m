From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fast-ssh: init at 0.3.1
Date: Sat, 25 Dec 2021 23:28:06 +0000
Message-ID: <152154.rc775178498@nixpkgs.nixlore.dev>
In-Reply-To: <152154@nixpkgs.nixlore.dev>
References: <152154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152154#discussion_r775178498
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-cli/default.nix b/pkgs/tools/security/step-cli/default.nix
> @@ -5,15 +5,17 @@
>  
>  buildGoModule rec {
>    pname = "step-cli";
> -  version = "0.17.7";
> +  version = "0.18.0";

Included by accident?
