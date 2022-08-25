From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Thu, 25 Aug 2022 13:11:27 +0000
Message-ID: <181484.rc954949678@nixpkgs.nixlore.dev>
In-Reply-To: <181484@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r954949678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -58,6 +58,12 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [infnoise](https://github.com/leetronics/infnoise), a hardware True Random Number Generator dongle.
>    Available as [services.infnoise](options.html#opt-services.infnoise.enable).
> +
> +- [mlflow](https://mlflow.org/), an open source platform to manage the ML
> +  lifecycle, including experimentation, reproducibility, deployment, and a
> +  central model registry. Available as
> +  [services.mlflow](options.html#opt-services.mlflow.enable).

```suggestion
- [mlflow](https://mlflow.org/), an open source platform to manage the ML lifecycle, including experimentation, reproducibility, deployment, and
  a central model registry. Available as [services.mlflow](options.html#opt-services.mlflow.enable).
```
