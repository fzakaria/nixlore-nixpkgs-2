From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eludris: init at 0.3.3
Date: Fri, 10 Mar 2023 22:06:45 +0000
Message-ID: <220556.rc1132929168@nixpkgs.nixlore.dev>
In-Reply-To: <220556.patch.30d8b2afa815@nixpkgs.nixlore.dev>
References: <220556@nixpkgs.nixlore.dev> <220556.patch.30d8b2afa815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220556#discussion_r1132929168
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11207,6 +11207,15 @@
> [...]
>      githubId = 11265;
>    };
> +  ooliver1 = {
> +    name = "Oliver Wilkes";
> +    email = "oliverwilkes2006@icloud.com";
> +    github = "ooliver1";
> +    githubId = 34910574;
> +    key = [{

```suggestion
    keys = [{
```
