From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb1 - enable build with examples
Date: Sat, 24 Dec 2022 14:07:39 +0000
Message-ID: <207513.rc1056826775@nixpkgs.nixlore.dev>
In-Reply-To: <207513.patch.b64bd4531b9b@nixpkgs.nixlore.dev>
References: <207513@nixpkgs.nixlore.dev> <207513.patch.b64bd4531b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207513#discussion_r1056826775
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16085,4 +16085,10 @@
>      github = "ziguana";
>      githubId = 45833444;
>    };
> +  snick = {

It's so much easier when this is the same as github nick ...

Also it seems the maintainers' list in this file is sorted, so please add at the correct position.

```suggestion
  realsnick = {
```
