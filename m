From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Fri, 10 Sep 2021 17:49:01 +0000
Message-ID: <136897.rc706365056@nixpkgs.nixlore.dev>
In-Reply-To: <136897.patch.dbd8269eabc9@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev> <136897.patch.dbd8269eabc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#discussion_r706365056
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8806,6 +8806,11 @@
>      githubId = 33375;
>      name = "Peter Sanford";
>    };
> +  pshirshov = {
> +    email = "pshirshov@eml.cc";
> +    github = "pshirshov";

```suggestion
    github = "pshirshov";
    githubId = 295225;
```
https://api.github.com/users/pshirshov
