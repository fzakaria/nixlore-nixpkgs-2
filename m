From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine{Unstable,Staging}: 7.4 -> 7.8; winetricks: 20210825 -> 20220411
Date: Sat, 07 May 2022 12:11:28 +0000
Message-ID: <170943.c1120199158@nixpkgs.nixlore.dev>
In-Reply-To: <170943@nixpkgs.nixlore.dev>
References: <170943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170943#issuecomment-1120199158
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this and it's working fine for me (better indeed than 7.4 since a few of my applications stopped working with it).

I would suggest merging this, since it's better to have a version that compiles slowly than not at all.

And investigate the parallel building issue separately.
