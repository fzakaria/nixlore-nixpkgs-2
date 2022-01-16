From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-security-too: init at 4.1.2
Date: Sun, 16 Jan 2022 23:16:41 +0000
Message-ID: <155212.rc785541012@nixpkgs.nixlore.dev>
In-Reply-To: <155212.patch.5a82b24bd5ab@nixpkgs.nixlore.dev>
References: <155212@nixpkgs.nixlore.dev> <155212.patch.5a82b24bd5ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155212#discussion_r785541012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-security-too/default.nix b/pkgs/development/python-modules/flask-security-too/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    "test_recoverable_flag"
> +    "test_requires_confirmation_error_redirect"
> +    "test_registerable_flag"
> +    "test_permissions_required"
> +    "test_find_user"
> +    "test_simple_signin"
> +
> +  ];

```suggestion
    "test_simple_signin"
  ];
```
