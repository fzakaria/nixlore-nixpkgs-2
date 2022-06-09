From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scrcpy: Could not initialize SDL: No available video device
Date: Thu, 09 Jun 2022 04:36:35 +0000
Message-ID: <176781.c1150660133@nixpkgs.nixlore.dev>
In-Reply-To: <176781@nixpkgs.nixlore.dev>
References: <176781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176781#issuecomment-1150660133
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently only have headless NixOS machines so I can't confirm the package works on it, but it does work fine w/ Nix on Linux Mint Una and Nix on macOS Monterey. Is there a reason you do `sudo scrcpy` rather than just `scrcpy`?
