From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bsdiff: security and bug fixes
Date: Sun, 14 Nov 2021 18:59:15 +0000
Message-ID: <145955.rc748894349@nixpkgs.nixlore.dev>
In-Reply-To: <145955.rc748891318@nixpkgs.nixlore.dev>
References: <145955@nixpkgs.nixlore.dev> <145955.rc748891318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145955#discussion_r748894349
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bsdiff/CVE-2020-14315.patch b/pkgs/tools/compression/bsdiff/CVE-2020-14315.patch
> @@ -0,0 +1,384 @@
> +Description: patch for CVE-2020-14315

My bad, I forgot to commit the changes in default.nix
