From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Thu, 04 Apr 2024 20:59:49 +0000
Message-ID: <239384.c2038209777@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-2038209777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having a general way to override rustPlatform is better for future changes similar to this for other components unless overwriting the SDK is so involved that it needs a higher level function.
