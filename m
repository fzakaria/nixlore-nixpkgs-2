From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.hdfs: 2.5.8 -> 2.7.2
Date: Mon, 28 Aug 2023 19:04:06 +0000
Message-ID: <251851.rc1307798742@nixpkgs.nixlore.dev>
In-Reply-To: <251851.patch.0ae0833be384@nixpkgs.nixlore.dev>
References: <251851@nixpkgs.nixlore.dev> <251851.patch.0ae0833be384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251851#discussion_r1307798742
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdfs/default.nix b/pkgs/development/python-modules/hdfs/default.nix
> @@ -12,13 +12,13 @@
>  buildPythonPackage rec {
>    pname = "hdfs";
>    # See https://github.com/mtth/hdfs/issues/176.

```suggestion
```
we'll need to remove this comment now
