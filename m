From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidia_x11: 525.89.02 -> 530.41.03
Date: Sun, 26 Mar 2023 15:53:58 +0000
Message-ID: <222762.c1484139678@nixpkgs.nixlore.dev>
In-Reply-To: <222762@nixpkgs.nixlore.dev>
References: <222762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222762#issuecomment-1484139678
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao Could that be related to [NVIDIA/open-gpu-kernel-modules#419](https://github.com/NVIDIA/open-gpu-kernel-modules/issues/419)? Because that bug seems to affect the 525 driver as well.

Asked the reporter and he said that there was just no signal on HDMI port, maybe unrelated to this one. (And his hardware works fine on the 525 driver)
