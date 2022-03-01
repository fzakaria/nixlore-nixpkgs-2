From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Tue, 01 Mar 2022 04:49:44 +0000
Message-ID: <104457.c1055014741@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-1055014741
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Looks like the lei-sigpipe.t test is stuck. Last couple lines of output is

lei-sigpipe was fixed in 798bd392d (current top of master branch), one commit after what @ju1m packaged -- that should be an easy fix :)
