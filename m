From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.max-jobs defaults to auto which doesn't match nix's default
Date: Fri, 04 Nov 2022 18:35:49 +0000
Message-ID: <198668.c1303987394@nixpkgs.nixlore.dev>
In-Reply-To: <198668@nixpkgs.nixlore.dev>
References: <198668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198668#issuecomment-1303987394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, honestly I wouldn't want `1` on my machines.  (downloads, config files, etc.)  But it's just a default I guess, so it won't hinder me personally.

My proposal didn't get support, so let's see about this one... but in any case I believe these things should be designed as a package, all the parameters at once, instead of arguing about individual pieces.  And in release notes (thanks).
