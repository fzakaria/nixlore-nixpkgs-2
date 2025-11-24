From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-terminal: no sixel support
Date: Mon, 24 Nov 2025 05:40:42 +0000
Message-ID: <252845.c3569007059@nixpkgs.nixlore.dev>
In-Reply-To: <252845@nixpkgs.nixlore.dev>
References: <252845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252845#issuecomment-3569007059
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NixOS/xfce

If upstream support is still lacking after being removed (I haven't checked if there are any updates yet), we should request a change to https://arewesixelyet.com to mention it, and update it in xfce docs. An overlay would be still nice to make it work, even if sixel has many bugs (which is the main reason AFAIK the support was removed) some of us would still appriciate it :)
