From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables triggers kernel panics when "socket cgroupv2" expressions are being used
Date: Sat, 03 Sep 2022 05:06:59 +0000
Message-ID: <141228.c1236050178@nixpkgs.nixlore.dev>
In-Reply-To: <141228@nixpkgs.nixlore.dev>
References: <141228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141228#issuecomment-1236050178
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope this is no longer an issue. I'm fairly certain it was a kernel bug, but it might also had something to do with NixOS's kernel configuration (which triggered the bug). Anyways, I should close this issue as resolved.
