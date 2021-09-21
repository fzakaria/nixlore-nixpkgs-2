From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Tue, 21 Sep 2021 18:38:19 +0000
Message-ID: <135778.rc713320821@nixpkgs.nixlore.dev>
In-Reply-To: <135778.patch.d27aa5d17543@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.patch.d27aa5d17543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r713320821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    longDescription = ''
> +      Rover is a CLI for managing and maintaining data graphs with Apollo Studio.
> +    '';
> +    homepage = "https://www.apollographql.com/docs/rover/";
> +    changelog = "https://github.com/apollographql/rover/blob/main/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ farlion edude03 ];
> +    platforms = platforms.all;

```suggestion
```
