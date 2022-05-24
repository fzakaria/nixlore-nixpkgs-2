From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Tue, 24 May 2022 11:31:44 +0000
Message-ID: <120479.c1135796766@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1135796766
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alrighty. I have now added a commit, which removes old `manim` pkg, called `manim: rename to manimlib and remove` because the alias I put into `top-level/aliases.nix` has to be for something else but `manim`. Also I renamed the new package accordingly. I wondered if I should create an extra PR for the manim(lib) removal, though. I guess you will let me know :wink:
