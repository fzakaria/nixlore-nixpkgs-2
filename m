From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.23.69 -> 3.129.0
Date: Wed, 18 Jan 2023 10:19:14 +0000
Message-ID: <208798.rc1073347226@nixpkgs.nixlore.dev>
In-Reply-To: <208798.patch.318177054ba5@nixpkgs.nixlore.dev>
References: <208798@nixpkgs.nixlore.dev> <208798.patch.318177054ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208798#discussion_r1073347226
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/standardnotes/default.nix b/pkgs/applications/editors/standardnotes/default.nix
> @@ -57,6 +47,6 @@ in appimageTools.wrapType2 rec {
>      license = licenses.agpl3;
>      maintainers = with maintainers; [ mgregoire chuangzhu ];

Please add yourself as a maintainer.
