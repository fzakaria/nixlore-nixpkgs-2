From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] obsidian: upgrade dependency as requested by upstream
Date: Fri, 30 Sep 2022 03:04:03 +0000
Message-ID: <188552.c1263048423@nixpkgs.nixlore.dev>
In-Reply-To: <188552@nixpkgs.nixlore.dev>
References: <188552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188552#issuecomment-1263048423
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this falls under this bit from the "Backporting changes" section:
> Services which require a client to be up-to-date regardless. (E.g. spotify, steam, or discord)

- Built fine on 22.05.
- Run test done on unstable.
