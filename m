From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicost: init at 1.1.15
Date: Sun, 10 Apr 2022 19:20:36 +0000
Message-ID: <165666.rc846830083@nixpkgs.nixlore.dev>
In-Reply-To: <165666.patch.4fe96125c92f@nixpkgs.nixlore.dev>
References: <165666@nixpkgs.nixlore.dev> <165666.patch.4fe96125c92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165666#discussion_r846830083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicost/default.nix b/pkgs/applications/science/electronics/kicost/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    XlsxWriter
> +    tqdm
> +    requests
> +    validators
> +    wxPython_4_1
> +    colorama
> +  ];
> +

Please try to run the tests https://github.com/hildogjr/KiCost/tree/master/tests
