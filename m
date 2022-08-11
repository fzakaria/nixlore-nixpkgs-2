From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3Packages.debugpy build error under aarch64-darwin
Date: Thu, 11 Aug 2022 01:11:42 +0000
Message-ID: <185289.c1211455437@nixpkgs.nixlore.dev>
In-Reply-To: <185289@nixpkgs.nixlore.dev>
References: <185289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185289#issuecomment-1211455437
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the latest hydra builds are ok:
- `python39Packages.debugpy`: https://hydra.nixos.org/build/186233629
- `python310Packages.debugpy`: https://hydra.nixos.org/build/186218528

Is this still a problem for you?
