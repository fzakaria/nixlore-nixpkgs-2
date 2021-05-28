From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsname-cni: init at 1.1.1
Date: Fri, 28 May 2021 18:26:39 +0000
Message-ID: <124251.rc641735871@nixpkgs.nixlore.dev>
In-Reply-To: <124251.rc637974186@nixpkgs.nixlore.dev>
References: <124251@nixpkgs.nixlore.dev> <124251.rc637974186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124251#discussion_r641735871
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6599,6 +6599,16 @@
> [...]
> +    github = "mikroskeem";
> +    githubId = 3490861;
> +    name = "Mark Vainomaa";
> +    keys = [{
> +      longkeyid = "rsa4096/0xDA015B05B5A11B22";
> +      fingerprint = "DB43 2895 CF68 F0CE D4B7  EF60 DA01 5B05 B5A1 1B22";
> +    }];
> +  };

it should be able to filter it out
