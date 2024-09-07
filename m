From: "ofekd" <ofekd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable test timeouts in meson check globally
Date: Sat, 07 Sep 2024 20:18:29 +0000
Message-ID: <247024.c2336429357@nixpkgs.nixlore.dev>
In-Reply-To: <247024@nixpkgs.nixlore.dev>
References: <247024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247024#issuecomment-2336429357
X-GitHub-Login: ofekd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin is there a way to apply this globally? I'm getting quite a few timeouts in different packages

Edit: to clarify -- without having all meson-dependent packages recompile, I just want to set this for the cache misses.
