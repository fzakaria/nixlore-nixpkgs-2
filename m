From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboot: add bootloader-related stuff only if they are available on host platform
Date: Sun, 04 Jun 2023 08:55:10 +0000
Message-ID: <235862.c1575475786@nixpkgs.nixlore.dev>
In-Reply-To: <235862@nixpkgs.nixlore.dev>
References: <235862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235862#issuecomment-1575475786
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does netboot even need GRUB.  What "other modules" require it?  Can we just fix those?
