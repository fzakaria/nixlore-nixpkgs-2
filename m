From: "iagocq" <iagocq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 22 May 2021 13:39:18 +0000
Message-ID: <102547.c846409957@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-846409957
X-GitHub-Login: iagocq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora I currently have pulseaudio (the package) installed alongside pipewire with no problems. Before pipewire added the configuration file way of adding virtual sinks, I used pactl to load modules, and it worked flawlessly. I imagine adding it to check info isn't dangerous
