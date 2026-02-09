From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webex: application doesn't start after some reboots
Date: Mon, 09 Feb 2026 14:26:50 +0000
Message-ID: <254950.c3872047048@nixpkgs.nixlore.dev>
In-Reply-To: <254950@nixpkgs.nixlore.dev>
References: <254950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254950#issuecomment-3872047048
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know there is a problem with startup when the client tries to self-update and downloads new version into `~/.local/share/WebexLauncher`.
> 
> Can you try deleting this folder and starting the client again?
> 
> $ rm -rf ~/.local/share/WebexLauncher

Ping.
Had it happen to me today. Can one prevent this?
