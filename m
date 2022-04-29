From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to work around dynamic linking problems caused by glibc updates
Date: Fri, 29 Apr 2022 13:21:35 +0000
Message-ID: <170897.c1113304193@nixpkgs.nixlore.dev>
In-Reply-To: <170897@nixpkgs.nixlore.dev>
References: <170897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170897#issuecomment-1113304193
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realize there was actually a way to work around this? When I encounter it I just try to use less from my non-NixOS distro so everything I need is glibc 2.34.

Are you referring to messing with `LD_PRELOAD` as described in the related discussion you provided? I'd love to work on addressing this but I would appreciate a few more clues on how if you have them.
