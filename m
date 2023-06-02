From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: init at 0.9.2
Date: Fri, 02 Jun 2023 21:36:29 +0000
Message-ID: <234977.rc1214864335@nixpkgs.nixlore.dev>
In-Reply-To: <234977.rc1214744427@nixpkgs.nixlore.dev>
References: <234977@nixpkgs.nixlore.dev> <234977.rc1214744427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234977#discussion_r1214864335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/livebook/default.nix b/pkgs/servers/web-apps/livebook/default.nix
> @@ -0,0 +1,45 @@
> +# Created with inspiration from https://github.com/hauleth/nix-elixir/blob/master/pkgs/livebook.nix

The linked file is using nix code that is not in line with our coding standard. Also this file is seemingly a very basic mix build making the link not that useful. So the link is most likely only going to rot over time and becoming less relevant. Actually right now it points to version 0.8.0 while we are adding 0.9.2.

```suggestion
```
