From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma on wayland: legacy X11 apps fail to autostart due to missing X11 server but start flawlessly after plasma gets initialized
Date: Tue, 11 Apr 2023 16:40:23 +0000
Message-ID: <225605.c1503750269@nixpkgs.nixlore.dev>
In-Reply-To: <225605@nixpkgs.nixlore.dev>
References: <225605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225605#issuecomment-1503750269
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was more expecting it to work with systemd, but not with the old startup code. AFAIK systemd startup is also the upstream default.
