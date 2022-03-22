From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfn-nag: init at 0.8.9
Date: Tue, 22 Mar 2022 02:48:05 +0000
Message-ID: <164816.rc831723469@nixpkgs.nixlore.dev>
In-Reply-To: <164816.patch.9496786b36c4@nixpkgs.nixlore.dev>
References: <164816@nixpkgs.nixlore.dev> <164816.patch.9496786b36c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164816#discussion_r831723469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cfn-nag/default.nix b/pkgs/development/tools/cfn-nag/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    description = "Linting tool for CloudFormation templates";
> +    homepage = "https://github.com/stelligent/cfn_nag";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ wolfangaukang ];
> +    platforms = platforms.unix;
> +  };
> +}
> +

```suggestion
```
