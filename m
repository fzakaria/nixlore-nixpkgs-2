From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Tue, 28 Nov 2023 02:15:59 +0000
Message-ID: <257692.c1828952152@nixpkgs.nixlore.dev>
In-Reply-To: <257692@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#issuecomment-1828952152
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @martinetd Can we drop the initial commit with 2.1.66 and directly start at 23.10 (ideally 23.10.1)? I presume so
> 
> Sure feel free to rewrite history, but the commit should be separate as it updates anki too, not just anki-sync-server. So I guess you can reoder the commits and squash the test fix, but that's about it? I have no hard preference, feel free to do as you like :)

I started with 2.1.66 and make a separate commit to update to 23.10.1.
