From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Systemd shutdown ramfs fixup
Date: Mon, 25 Apr 2022 10:43:15 +0000
Message-ID: <170123.c1108402645@nixpkgs.nixlore.dev>
In-Reply-To: <170123@nixpkgs.nixlore.dev>
References: <170123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170123#issuecomment-1108402645
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So https://github.com/NixOS/nixpkgs/pull/168774#issuecomment-1100748700 was actually not sufficient, and this is the followup fix?

If that's the case, can we update the VM test (and assert for some more outputs that should be visible in stdout)?
