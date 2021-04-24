From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fosspay: init at unstable-2020-12-02
Date: Sat, 24 Apr 2021 10:36:47 +0000
Message-ID: <119750.rc619641878@nixpkgs.nixlore.dev>
In-Reply-To: <119750.patch.f5d8ca05dbf8@nixpkgs.nixlore.dev>
References: <119750@nixpkgs.nixlore.dev> <119750.patch.f5d8ca05dbf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119750#discussion_r619641878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11226,6 +11226,16 @@
> [...]
> +    name = "Patryk Niedźwiedziński";
> +    email = "pniedzwiedzinski19@gmail.com";
> +    github = "pniedzwiedzinski";
> +    githubId = 19212948;
> +    keys = [{
> +      longkeyid = "rsa4096/0xFC6AE50A8309FBE9";
> +      fingerprint = "4414 ADCF BF17 155A 7797  D6C4 FC6A E50A 8309 FBE9";
> +    }]

```suggestion
    }];
```
