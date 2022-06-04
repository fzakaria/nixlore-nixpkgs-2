From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi's urllib3 might be vulnerable to CVE-2021-33503
Date: Sat, 04 Jun 2022 21:10:25 +0000
Message-ID: <176270.c1146686083@nixpkgs.nixlore.dev>
In-Reply-To: <176270@nixpkgs.nixlore.dev>
References: <176270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176270#issuecomment-1146686083
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Manually running the [update script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/kodi/addons/addon-update-script/default.nix) would let us know... if you have the capacity.

How do I run it?
EDIT: `nix-shell maintainers/scripts/update.nix --argstr package kodiPlugins.urllib3`
