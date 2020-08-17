From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadowsocks-v2ray-plugin: init at 1.3.1
Date: Mon, 17 Aug 2020 00:56:39 +0000
Message-ID: <95567.rc471184407@nixpkgs.nixlore.dev>
In-Reply-To: <95567.patch.935557f078ed@nixpkgs.nixlore.dev>
References: <95567@nixpkgs.nixlore.dev> <95567.patch.935557f078ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95567#discussion_r471184407
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -247,6 +247,12 @@
>      githubId = 732652;
>      name = "Andreas Herrmann";
>    };
> +  ahrzb = {

Please move this to a separate commit:
```
maintainers: add ahrzb
v2ray-plugin: init at 1.3.1
```
