From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.iproute2: fix build
Date: Mon, 12 Sep 2022 18:29:33 +0000
Message-ID: <190957.c1244134601@nixpkgs.nixlore.dev>
In-Reply-To: <190957@nixpkgs.nixlore.dev>
References: <190957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190957#issuecomment-1244134601
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`iproute` is an alias for `iproute2` and ideally we don't reference aliases in the commit message.
