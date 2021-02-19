From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Fri, 19 Feb 2021 22:27:56 +0000
Message-ID: <112891.c782413074@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-782413074
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg so far I haven't been able to get this to update after calling `systemctl daemon-reexec` (ie. it only works on boot), but I haven't dug in deep enough to know if that is really true or not.

Please ping back here if you discover anything. Thanks!
