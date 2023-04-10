From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laurel: init at 0.5.2
Date: Mon, 10 Apr 2023 22:45:11 +0000
Message-ID: <225615.rc1162146210@nixpkgs.nixlore.dev>
In-Reply-To: <225615.patch.d9389772d2c2@nixpkgs.nixlore.dev>
References: <225615@nixpkgs.nixlore.dev> <225615.patch.d9389772d2c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225615#discussion_r1162146210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/laurel/default.nix b/pkgs/servers/monitoring/laurel/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, acl
> +, fetchFromGitHub
> +, rustPlatform
> +, ...

```suggestion
```
