From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: 4.0.4 -> 4.1.1
Date: Thu, 18 Nov 2021 11:01:34 +0000
Message-ID: <120322.rc752131280@nixpkgs.nixlore.dev>
In-Reply-To: <120322.patch.377aca0b1b53@nixpkgs.nixlore.dev>
References: <120322@nixpkgs.nixlore.dev> <120322.patch.377aca0b1b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120322#discussion_r752131280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -1,54 +1,57 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "arsenetar";
>      repo = "dupeguru";
>      rev = version;
> -    sha256 = "0ma4f1c6vmpz8gi4sdy43x1ik7wh42wayvk1iq520d3i714kfcpy";
> +    sha256 = "1a34kkw2xyfdirv0nw5w6v7s2db4cfn17ksnnblkl7ahndr6hlnj";
>      fetchSubmodules = true;

There are no msubodules in the repo.
