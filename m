From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gh: /usr/bin/gh: No such file or directory
Date: Sat, 20 Aug 2022 07:07:33 +0000
Message-ID: <187463.c1221247545@nixpkgs.nixlore.dev>
In-Reply-To: <187463@nixpkgs.nixlore.dev>
References: <187463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187463#issuecomment-1221247545
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, thanks. My `.gitconfig` was left over from a previous non-Nix installation with the whole home directory. SSH worked because the nix-packaged `gh` wrote it, HTTPS didn't because I used that earlier.

Thanks for the help.
