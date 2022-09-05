From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwidth: 1.11.2 -> 1.11.2b
Date: Mon, 05 Sep 2022 06:17:46 +0000
Message-ID: <174375.c1236579274@nixpkgs.nixlore.dev>
In-Reply-To: <174375@nixpkgs.nixlore.dev>
References: <174375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174375#issuecomment-1236579274
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At one point I had this tested and working on a bunch of different platforms, but each minor/micro release keeps making small changes to the makefiles that break builds and there's no public source control so I don't know why these changes are being made. I'd say it's fine to merge, and we'll consider x86_64-linux the only truly supported platform :/
