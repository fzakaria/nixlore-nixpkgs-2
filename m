From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidcam: 1.9.0 -> 2.0.0
Date: Wed, 24 May 2023 08:05:09 +0000
Message-ID: <226952.c1560641270@nixpkgs.nixlore.dev>
In-Reply-To: <226952@nixpkgs.nixlore.dev>
References: <226952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226952#issuecomment-1560641270
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still needed since the package is looking for `libusbmuxd` instead of `libusbmuxd-2.0`.
