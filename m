From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicost: init at 1.1.15
Date: Fri, 08 Apr 2022 13:22:20 +0000
Message-ID: <165666.rc846106463@nixpkgs.nixlore.dev>
In-Reply-To: <165666.patch.4fe96125c92f@nixpkgs.nixlore.dev>
References: <165666@nixpkgs.nixlore.dev> <165666.patch.4fe96125c92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165666#discussion_r846106463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicost/default.nix b/pkgs/applications/science/electronics/kicost/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    tqdm
> +    requests
> +    validators
> +    wxPython_4_1
> +    colorama
> +  ];
> +
> +  doCheck = true;

```suggestion
```
that is the default
