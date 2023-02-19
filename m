From: "MasterMind2k" <MasterMind2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Sun, 19 Feb 2023 12:44:34 +0000
Message-ID: <207552.c1435979386@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1435979386
X-GitHub-Login: MasterMind2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running with card. Without setting "modesetting" as video driver for xserver I don't see the cursor. Running xserver on modesetting I do notice HiDPI behaviour is a little bit off.

Other than that, it seems to work. Will write down if I get any crashed during the week.
