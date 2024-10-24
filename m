From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Thu, 24 Oct 2024 17:05:05 +0000
Message-ID: <239384.c2435850343@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-2435850343
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've just been confused by where the apple-sdk fixes have been released.  It looks like they've been merged into the `staging` (and `staging-next`) branch which itself is still working towards `master` (and, subsequently, `nixpkgs-unstable`) here: https://github.com/NixOS/nixpkgs/pull/348827
