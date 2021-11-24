From: "rollschild" <rollschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` crashes/quits DE/WM
Date: Wed, 24 Nov 2021 13:51:29 +0000
Message-ID: <146727.c977898085@nixpkgs.nixlore.dev>
In-Reply-To: <146727@nixpkgs.nixlore.dev>
References: <146727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146727#issuecomment-977898085
X-GitHub-Login: rollschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tricky part of this issue is that I was able to upgrade without quitting Sway and I thought the issue was resolved (although at the end of the text outputs of `nixos-rebuild switch` it still said `could not find any previously installed systemd-boot`). But a couple of days later when I tried upgrading again this issue resurfaced. Let me try to upgrade a couple more times and if this issue doesn't show up again I can close this.
