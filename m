From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] linuxPackages.nvidia_x11: fix sporadic kmalloc crash
Date: Thu, 25 Feb 2021 20:21:03 +0000
Message-ID: <113975.r598972656@nixpkgs.nixlore.dev>
In-Reply-To: <113975@nixpkgs.nixlore.dev>
References: <113975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113975#pullrequestreview-598972656
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is probably fine, but since I haven't hit this bug myself, the patch you provided was posted by an ordinary forum user and not an NVidia dev, and I'm not acquainted with the internals of the kernel driver, I don't think I'm able to vouch for this as a code reviewer. Please remove me.
