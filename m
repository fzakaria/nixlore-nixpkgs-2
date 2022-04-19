From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium coredump on wayland screenshare
Date: Tue, 19 Apr 2022 14:54:46 +0000
Message-ID: <167526.c1102755026@nixpkgs.nixlore.dev>
In-Reply-To: <167526@nixpkgs.nixlore.dev>
References: <167526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167526#issuecomment-1102755026
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a week old to nix, but trying to figure out a way to patch it. It seems it needs a special flag due to it's location:

https://github.com/archlinux/svntogit-packages/commit/a2bb9f499f45565412350e1906b4e897689268f5
https://github.com/NixOS/nixpkgs/pull/169317
