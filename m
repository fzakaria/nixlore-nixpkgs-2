From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] concord: init at 2.2.0
Date: Fri, 03 Feb 2023 11:12:39 +0000
Message-ID: <214350.rc1095685973@nixpkgs.nixlore.dev>
In-Reply-To: <214350@nixpkgs.nixlore.dev>
References: <214350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214350#discussion_r1095685973
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = with lib; {
> +    description = "A Discord API wrapper library made in C";
> +    homepage = "https://github.com/Cogmasters/concord";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ mrtuxa ];
> +  };
> +}

```suggestion
}

```
