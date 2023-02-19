From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `authenticator-4.1.6`: Failed to retrieve template child
Date: Sun, 19 Feb 2023 10:07:18 +0000
Message-ID: <216770.c1435945537@nixpkgs.nixlore.dev>
In-Reply-To: <216770@nixpkgs.nixlore.dev>
References: <216770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216770#issuecomment-1435945537
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know much about packaging for Nix but looking at the diff you posted , have you tried with the whole commit hash? Also don't you need to update the sha256 hash?

You were right - thanks for the hint! - I was indeed still building fractal-next from before the fix :disappointed:
