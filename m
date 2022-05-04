From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: gpu rasterization and hardware acceleration broken
Date: Wed, 04 May 2022 14:34:29 +0000
Message-ID: <137232.c1117393782@nixpkgs.nixlore.dev>
In-Reply-To: <137232@nixpkgs.nixlore.dev>
References: <137232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137232#issuecomment-1117393782
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danyeet well, if you're on X, then you should be able to try the latest `nixos-unstable` with overrides like above to get it to work. At least it works for me with this fix. If you're on Wayland, then a bit more work is needed.
