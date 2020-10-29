From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss-bridge-cli: init
Date: Thu, 29 Oct 2020 20:06:55 +0000
Message-ID: <102093.rc514534771@nixpkgs.nixlore.dev>
In-Reply-To: <102093.patch.1d4dc932d53b@nixpkgs.nixlore.dev>
References: <102093@nixpkgs.nixlore.dev> <102093.patch.1d4dc932d53b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102093#discussion_r514534771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rss-bridge-cli/default.nix b/pkgs/applications/misc/rss-bridge-cli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +      openssl
> +      mbstring
> +      simplexml
> +      curl
> +      json
> +      filter
> +      sqlite3
> +      iconv

```suggestion
      curl
      filter
      iconv
      json
      mbstring
      openssl
      simplexml
      sqlite3
```
