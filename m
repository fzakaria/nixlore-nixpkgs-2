From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HDMI display stucks on `Starting Kernel ...` on Raspberry Pi 3 Model B V1.2
Date: Mon, 10 May 2021 18:50:07 +0000
Message-ID: <104609.c837137293@nixpkgs.nixlore.dev>
In-Reply-To: <104609@nixpkgs.nixlore.dev>
References: <104609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104609#issuecomment-837137293
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try with the newest LTS kernel, 5.10? It is the kernel used by the current "unstable" generic SD images.

HDMI output is working on my end flawlessly, but again HDMI output sometimes can fail with hardware-specific issues :/.
