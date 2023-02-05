From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: rename several settings
Date: Sun, 05 Feb 2023 22:07:40 +0000
Message-ID: <211991.c1418277762@nixpkgs.nixlore.dev>
In-Reply-To: <211991@nixpkgs.nixlore.dev>
References: <211991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211991#issuecomment-1418277762
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no reason to seek equality between them. One is a server/daemon, other is a client. They are different programs to different (albeit related) purposes.

except they are both using openssh aka the same program ? Hence most options have similar names. True for forwardX11 and X11Forwarding though ! anyway it's not like I want to do the work, it's just sthg I wanted to mention. This MR is ready from my point of view so far.
