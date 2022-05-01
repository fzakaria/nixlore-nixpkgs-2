From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-tui: add collection variant patch
Date: Sun, 01 May 2022 22:21:26 +0000
Message-ID: <170915.c1114351783@nixpkgs.nixlore.dev>
In-Reply-To: <170915@nixpkgs.nixlore.dev>
References: <170915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170915#issuecomment-1114351783
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe you have a better idea how to patch rspotify and use it in the `Cargo.lock`. I haven't really done much with rust yet so I have limited experience.

I am also honestly not sure how to do this, I don't have too much rust/nix packaging experience. I tried to find similar packages in nixpkgs that do this, but I couldn't find any. Simply replacing a rust crate with a patched crate doesn't seem like an odd thing to do, so I'm not sure why I can't figure it out
