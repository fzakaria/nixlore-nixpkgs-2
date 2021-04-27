From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Tue, 27 Apr 2021 05:16:59 +0000
Message-ID: <120763.rc620871913@nixpkgs.nixlore.dev>
In-Reply-To: <120763.patch.f99ab79b9447@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev> <120763.patch.f99ab79b9447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r620871913
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3991,6 +3991,16 @@
> [...]
> +    github = "vale981";
> +    githubId = 4025991;
> +    name = "Valentin Boettcher";
> +    keys = [{
> +      longkeyid = "rsa2048/0xC22D4DE4D7B32D19";
> +      fingerprint = "45A9 9917 578C D629 9F5F  B5B4 C22D 4DE4 D7B3 2D19";
> +    }];
> +  };

Should  be a separate commit: `maintainers: add Valentin Boettcher`
