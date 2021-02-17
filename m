From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services/kmscon: fix systemd configuration
Date: Wed, 17 Feb 2021 09:33:50 +0000
Message-ID: <113237.c780427058@nixpkgs.nixlore.dev>
In-Reply-To: <113237@nixpkgs.nixlore.dev>
References: <113237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113237#issuecomment-780427058
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make `kmscon` run on every new tty right? Could we also add an option to the module so it only runs on certain ttys?
