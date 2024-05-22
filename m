From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: Add `waylandSupport` option
Date: Wed, 22 May 2024 06:23:39 +0000
Message-ID: <180287.c2123954190@nixpkgs.nixlore.dev>
In-Reply-To: <180287@nixpkgs.nixlore.dev>
References: <180287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180287#issuecomment-2123954190
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Raylib works for we with Wayland, I think this is handled in the glfw package.

It doesn't actually work for me on nixos-unstable unless I downgrade to the glfw from 3.4 to 3.3.10.
