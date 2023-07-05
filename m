From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] bloodhound-python: init at 1.0.1
Date: Wed, 05 Jul 2023 20:08:34 +0000
Message-ID: <241748.rc1253595517@nixpkgs.nixlore.dev>
In-Reply-To: <241748@nixpkgs.nixlore.dev>
References: <241748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241748#discussion_r1253595517
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5147,6 +5147,12 @@
>        fingerprint = "FC1D 3E4F CBCA 80DF E870  6397 C811 6E3A 0C1C A76A";
>      }];
>    };
> +  exploitoverload = {

This change should go to a separate commit in this PR. See https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers
