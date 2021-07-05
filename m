From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgadmin4: init at 5.4
Date: Mon, 05 Jul 2021 22:13:48 +0000
Message-ID: <128986.rc664141399@nixpkgs.nixlore.dev>
In-Reply-To: <128986.patch.b90fcde00997@nixpkgs.nixlore.dev>
References: <128986@nixpkgs.nixlore.dev> <128986.patch.b90fcde00997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128986#discussion_r664141399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-security-too/default.nix b/pkgs/development/python-modules/flask-security-too/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pytest
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.org/project/Flask-Security-Too/";
> +    description = "Simple security for Flask apps (fork)";
> +    license = licenses.mit;
> +    platforms = platforms.all;

```suggestion
```
