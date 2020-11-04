From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Wed, 04 Nov 2020 23:32:58 +0000
Message-ID: <102668.rc517692975@nixpkgs.nixlore.dev>
In-Reply-To: <102668.patch.4f983e41c692@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev> <102668.patch.4f983e41c692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#discussion_r517692975
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2733,6 +2733,10 @@
>        fingerprint = "67FE 98F2 8C44 CF22 1828  E12F D57E FA62 5C9A 925F";
>      }];
>    };
> +  euandreh = {
> +    name = "EuAndreh";
> +    email = "eu@euandre.org";
> +  };

```suggestion
  euandreh = {
    name = "EuAndreh";
    email = "eu@euandre.org";
    githubId = 2935736;
    github = "EuAndreh";
  };
```
