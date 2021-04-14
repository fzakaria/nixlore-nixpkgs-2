From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.karton-config-extractor: init at 1.0.0
Date: Wed, 14 Apr 2021 21:05:09 +0000
Message-ID: <119461.rc613586298@nixpkgs.nixlore.dev>
In-Reply-To: <119461.patch.5bb9bce7ed0e@nixpkgs.nixlore.dev>
References: <119461@nixpkgs.nixlore.dev> <119461.patch.5bb9bce7ed0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119461#discussion_r613586298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/malduck/default.nix b/pkgs/development/python-modules/malduck/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pefile
> +    pycryptodomex
> +    pyelftools
> +    typing-extensions
> +    yara-python
> +  ];
> +
> +  # Project has no tests. They will come with the next release

```suggestion
  # Project has no tests. They will come with the next release
```
