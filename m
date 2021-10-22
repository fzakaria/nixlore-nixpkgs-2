From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: make pkgsMusl a no-op
Date: Fri, 22 Oct 2021 09:24:02 +0000
Message-ID: <136549.c949446313@nixpkgs.nixlore.dev>
In-Reply-To: <136549@nixpkgs.nixlore.dev>
References: <136549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136549#issuecomment-949446313
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic.pkgsMusl` seems to work fine for me, e. g. I can build `pkgsStatic.pkgsMusl.hello`. I don't think there's a need for this change here?
