From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgadmin4: init at 5.4
Date: Mon, 05 Jul 2021 22:17:15 +0000
Message-ID: <128986.rc664142098@nixpkgs.nixlore.dev>
In-Reply-To: <128986.patch.b09d6bc10981@nixpkgs.nixlore.dev>
References: <128986@nixpkgs.nixlore.dev> <128986.patch.b09d6bc10981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128986#discussion_r664142098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-gravatar/default.nix b/pkgs/development/python-modules/flask-gravatar/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    flask
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/zzzsochi/Flask-Gravatar";
> +    description = "Small and simple integration of gravatar into flask";
> +    license = licenses.bsd3;
> +    platforms = platforms.all;

```suggestion
```
