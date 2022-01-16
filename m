From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blightmud: init at 3.5.0
Date: Sun, 16 Jan 2022 14:54:05 +0000
Message-ID: <154058.c1013890370@nixpkgs.nixlore.dev>
In-Reply-To: <154058@nixpkgs.nixlore.dev>
References: <154058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154058#issuecomment-1013890370
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported this to 21.11 in https://github.com/NixOS/nixpkgs/pull/155125

> When the backport pull request is merged and you have the necessary privileges you can also replace the label 9.needs: port to stable with 8.has: port to stable on the original pull request. This way maintainers can keep track of missing backports easier.

~If someone has the perms to add a `8.has: port` label to this PR I'd appreciate it. I don't have the required perms myself.~
