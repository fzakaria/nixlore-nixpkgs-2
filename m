From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 1.8.6 -> 2.0.1
Date: Sat, 24 Apr 2021 14:13:31 +0000
Message-ID: <120049.rc619664477@nixpkgs.nixlore.dev>
In-Reply-To: <120049.rc618014145@nixpkgs.nixlore.dev>
References: <120049@nixpkgs.nixlore.dev> <120049.rc618014145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120049#discussion_r619664477
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -1,40 +1,68 @@
> [...]
>      description = "Argo CD is a declarative, GitOps continuous delivery tool for Kubernetes";
>      homepage = "https://github.com/argoproj/argo";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ shahrukh330 ];
> +    maintainers = with maintainers; [ shahrukh330 superherointj ];
>    };
> +
>  }

Done
