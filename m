From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: 1.1.6-> 1.1.8 & Add darwin support
Date: Wed, 23 Dec 2020 06:08:16 +0000
Message-ID: <107443.rc547690561@nixpkgs.nixlore.dev>
In-Reply-To: <107443@nixpkgs.nixlore.dev>
References: <107443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107443#discussion_r547690561
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zchunk/darwin.patch b/pkgs/development/libraries/zchunk/darwin.patch
> @@ -0,0 +1,26 @@
> +diff --git a/meson.build b/meson.build

https://github.com/zchunk/zchunk/issues/24 mentions that in theory they have osx. I wonder if we can contribute that.

(would still be required here until they merge)
