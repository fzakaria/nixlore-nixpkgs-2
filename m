From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alacritty: startup fails with `Could not create EGL display object`
Date: Wed, 12 May 2021 03:10:28 +0000
Message-ID: <122671.c839399163@nixpkgs.nixlore.dev>
In-Reply-To: <122671@nixpkgs.nixlore.dev>
References: <122671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122671#issuecomment-839399163
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure this is an issue with all GL apps on non-NixOS systems. Check out https://github.com/guibou/nixGL/ -- it's what I used when I was using Nix on Arch.
