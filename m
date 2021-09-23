From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gigalixir: init 1.2.3
Date: Thu, 23 Sep 2021 19:35:01 +0000
Message-ID: <139212.rc715095181@nixpkgs.nixlore.dev>
In-Reply-To: <139212.rc715085036@nixpkgs.nixlore.dev>
References: <139212@nixpkgs.nixlore.dev> <139212.rc715085036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139212#discussion_r715095181
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rollbar/default.nix b/pkgs/development/python-modules/rollbar/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    webob
> +    blinker
> +    unittest2
> +    mock
> +    enum-compat

Done
