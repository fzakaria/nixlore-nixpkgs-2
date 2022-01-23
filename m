From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Sun, 23 Jan 2022 18:46:31 +0000
Message-ID: <151902.c1019543649@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1019543649
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so from my point of view this is ready to be merged as is. I'm running RC3 on my main setup since it was released and didn't notice any new issues so far (apart from not being able to use the Wayland support of Electron apps (but luckily I don't need any Electron apps anymore) - that isn't a Sway bug though and there's still XWayland or nested Wayland compositors). The diff also looks good to me (a few additional changes but still a clean diff). So I suggest we merge this :) Or are there any objections left?
