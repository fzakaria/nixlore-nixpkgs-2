From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Fri, 17 Sep 2021 13:50:27 +0000
Message-ID: <137247.c921813009@nixpkgs.nixlore.dev>
In-Reply-To: <137247@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#issuecomment-921813009
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada, maybe it could work by using `darwin.apple_sdk_11_0` instead of `darwin.apple_sdk` (passed in the `all-packages.nix`)? Or would it only work on `Aarch64`?
