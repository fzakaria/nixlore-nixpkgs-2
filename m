From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis-plus-plus: init at 1.3.3
Date: Wed, 23 Mar 2022 04:12:13 +0000
Message-ID: <162641.rc832830959@nixpkgs.nixlore.dev>
In-Reply-To: <162641.patch.614cef9232d0@nixpkgs.nixlore.dev>
References: <162641@nixpkgs.nixlore.dev> <162641.patch.614cef9232d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162641#discussion_r832830959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/redis-plus-plus/default.nix b/pkgs/development/libraries/redis-plus-plus/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    homepage = "https://github.com/sewenew/redis-plus-plus";
> +    description = "Redis client written in C++";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ wheelsandmetal ];
> +  };
> +}
> +

one final new line to much.
