From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: add --no-local-copy option
Date: Fri, 06 Aug 2021 19:06:22 +0000
Message-ID: <111950.c894461803@nixpkgs.nixlore.dev>
In-Reply-To: <111950@nixpkgs.nixlore.dev>
References: <111950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111950#issuecomment-894461803
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jakobrs, wouldn't a reasonable alternative to this be just to launch the installer with the "copy to ram" option? That is typically what I do to avoid sluggishness and accidental usb removal.
