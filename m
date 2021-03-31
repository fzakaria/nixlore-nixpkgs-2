From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.14 -> 2.2.15
Date: Wed, 31 Mar 2021 17:46:46 +0000
Message-ID: <118138.rc605100040@nixpkgs.nixlore.dev>
In-Reply-To: <118138.rc604961944@nixpkgs.nixlore.dev>
References: <118138@nixpkgs.nixlore.dev> <118138.rc604961944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118138#discussion_r605100040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/gemset.nix b/pkgs/development/tools/vagrant/gemset.nix
> @@ -363,4 +353,4 @@
>      };
>      version = "1.3.5";
>    };
> -}
> +}

Its already fixed in the next release of bundix and editor check fails without this. Just add it and the check is happy.
