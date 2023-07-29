From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nextcloud: Fix tests, fix broken webdav url
Date: Sat, 29 Jul 2023 02:21:08 +0000
Message-ID: <245357.c1656522343@nixpkgs.nixlore.dev>
In-Reply-To: <245357@nixpkgs.nixlore.dev>
References: <245357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245357#issuecomment-1656522343
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @winterqt the Nextcloud tests were broken for me, with error messages of rclone that the webdav endpoint changed. These changes fixes the tests for me :)
