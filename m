From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 28 Sep 2023 07:19:22 +0000
Message-ID: <257780.rc1339646952@nixpkgs.nixlore.dev>
In-Reply-To: <257780.patch.e24655dedde8@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.patch.e24655dedde8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1339646952
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/versions.json b/pkgs/applications/misc/blender/versions.json
> @@ -0,0 +1,28 @@
> +{
> +
> +    "testing": {

Forgot to remove, will do so later. Planning on adding stable versions only in this json.
