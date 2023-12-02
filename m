From: "profiluefter" <profiluefter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidia.powerManagement.enable causing system suspend not to work
Date: Sat, 02 Dec 2023 18:18:31 +0000
Message-ID: <254614.c1837220760@nixpkgs.nixlore.dev>
In-Reply-To: <254614@nixpkgs.nixlore.dev>
References: <254614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254614#issuecomment-1837220760
X-GitHub-Login: profiluefter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue, am having it for a few months already (so it's not recent). If it's enabled my GPU also doesn't start at all and wayland stays blank on KDE Plasma. However if I disable it it just results in corrupted graphics after suspending which isn't much better. (Also I can screenshot it so I'm pretty sure it's not my faulty GPU)

Edit: GPUs I had this issue with: GTX 1080 Ti, GTX 1050 Ti
