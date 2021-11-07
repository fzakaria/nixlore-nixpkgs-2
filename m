From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 5.15 is not building
Date: Sun, 07 Nov 2021 00:13:13 +0000
Message-ID: <144894.c962528141@nixpkgs.nixlore.dev>
In-Reply-To: <144894@nixpkgs.nixlore.dev>
References: <144894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144894#issuecomment-962528141
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When filing bugs, please adhere to the issue template, in this case https://github.com/NixOS/nixpkgs/blob/master/.github/ISSUE_TEMPLATE/bug_report.md !

For me, `linuxPackages_latest.kernel` on b405a8b2d45 results in `/nix/store/3hh5wqk530bfpj9gls8qvhnqmxh5pm2p-linux-5.15`, so the kernel itself doesn't seem to be the problem. I'm happy to help, but I'd need a proper bugreport for that.
