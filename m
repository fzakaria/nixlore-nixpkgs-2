From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losslesscut-bin: 3.46.2 -> 3.48.2, refactor expression, and add aarch64-darwin support
Date: Fri, 14 Jan 2022 05:38:32 +0000
Message-ID: <154838.c1012791529@nixpkgs.nixlore.dev>
In-Reply-To: <154838@nixpkgs.nixlore.dev>
References: <154838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154838#issuecomment-1012791529
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just symlinked `$out/Applications/LosslessCut.app/Contents/MacOS/LosslessCut` to `$out/bin/losslesscut` to enable command line launching and `nix run`.

I'm not using Mac, and it needs to be tested by Mac users.
