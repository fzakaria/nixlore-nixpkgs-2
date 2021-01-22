From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drm/amdgpu crashes on suspend in none+xmonad session
Date: Fri, 22 Jan 2021 06:33:29 +0000
Message-ID: <109048.c765170561@nixpkgs.nixlore.dev>
In-Reply-To: <109048@nixpkgs.nixlore.dev>
References: <109048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109048#issuecomment-765170561
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernel `5.9.16` is unsupported as per https://www.kernel.org/ & https://lkml.org/lkml/2020/12/21/232, please retest with the `5.10` stable releases.
