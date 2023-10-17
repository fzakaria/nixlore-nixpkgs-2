From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Tue, 17 Oct 2023 09:55:49 +0000
Message-ID: <241534.c1766076750@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1766076750
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sorki Thanks! This is how I'm doing it now, all based on the device tree overlays - at least I'm fairly confident it will work once I can actually switch into the new boot generation! https://gist.github.com/SFrijters/206d2c09656affb04284f076c75a1969
