From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sshd: print the offending keys when we detect duplicate sshd config keys.
Date: Tue, 30 May 2023 23:12:35 +0000
Message-ID: <234755.c1569257459@nixpkgs.nixlore.dev>
In-Reply-To: <234755@nixpkgs.nixlore.dev>
References: <234755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234755#issuecomment-1569257459
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius it may be good to merge this and backport it to 23.05 before the release, since the current behaviour on the release branch is pretty confusing.
