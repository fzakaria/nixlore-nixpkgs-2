From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intensity-normalization: init at 2.0.1
Date: Sun, 19 Sep 2021 09:39:56 +0000
Message-ID: <136487.rc711715796@nixpkgs.nixlore.dev>
In-Reply-To: <136487.rc702389431@nixpkgs.nixlore.dev>
References: <136487@nixpkgs.nixlore.dev> <136487.rc702389431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136487#discussion_r711715796
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intensity-normalization/default.nix b/pkgs/development/python-modules/intensity-normalization/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    numpy
> +    scikit-fuzzy
> +    scikitimage
> +    scikit-learn
> +    scipy
> +    statsmodels
> +  ];
> +

It's not a "standard". I would say, it's more a "common practice" :wink:
