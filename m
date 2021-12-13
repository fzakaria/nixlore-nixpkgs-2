From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS broken on latest linux (>5.10)
Date: Mon, 13 Dec 2021 11:40:43 +0000
Message-ID: <150517.c992378531@nixpkgs.nixlore.dev>
In-Reply-To: <150517@nixpkgs.nixlore.dev>
References: <150517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150517#issuecomment-992378531
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep. It's working for over a month. You can cherry-pick this commit if you want:

https://github.com/Mic92/nixpkgs/commit/b31e0be77366618eab2a3f7a0648ec1786504732

archlinux zfs user likely also using these kernel versions for quite a while.
