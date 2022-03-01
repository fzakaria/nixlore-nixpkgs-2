From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Tue, 01 Mar 2022 02:44:03 +0000
Message-ID: <104457.c1054929412@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-1054929412
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil thanks again! Those tests succeed for me so [I've reported them upstream](https://public-inbox.org/meta/20220301023025.nwysnpzpn7nrashn@sourcephile.fr/T/#m3b1df31ed2aa4cdcc656414d017c8e24f7da4b55).
In the meantime I've bumped the version to `unstable-2022-02-18` in case this is another instance of the `EINVAL` problem with ZFS.
So could you please run the tests again to be sure?
