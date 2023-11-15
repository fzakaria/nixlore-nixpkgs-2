From: "Freakmiko" <Freakmiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: 1.4.1 -> 1.7.0
Date: Wed, 15 Nov 2023 18:50:26 +0000
Message-ID: <259076.rc1394645318@nixpkgs.nixlore.dev>
In-Reply-To: <259076.rc1375265260@nixpkgs.nixlore.dev>
References: <259076@nixpkgs.nixlore.dev> <259076.rc1375265260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259076#discussion_r1394645318
X-GitHub-Login: Freakmiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/package.json b/pkgs/servers/jellyseerr/package.json
> @@ -89,42 +89,41 @@
> [...]
>      "semver": "7.3.8",
>      "sqlite3": "5.1.4",
> -    "swagger-ui-express": "4.6.0",
> -    "swr": "2.0.0",
> -    "typeorm": "0.3.11",
> +    "swagger-ui-express": "4.6.2",
> +    "swr": "2.0.4",
> +    "typeorm": "0.3.12",

Right above that it says "Warning (For windows users)" so this shouldn't be of concern, right?
