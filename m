From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] headsetcontrol: init at 2.6
Date: Sun, 26 Dec 2021 20:28:29 +0000
Message-ID: <152003.rc775282039@nixpkgs.nixlore.dev>
In-Reply-To: <152003.patch.df6976b6cf12@nixpkgs.nixlore.dev>
References: <152003@nixpkgs.nixlore.dev> <152003.patch.df6976b6cf12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152003#discussion_r775282039
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6667,6 +6667,17 @@
>        fingerprint = "CC50 F82C 985D 2679 0703  AF15 19B0 82B3 DEFE 5451";
>      }];
>    };
> +  leixb = {

This should be in a seperate commit.
