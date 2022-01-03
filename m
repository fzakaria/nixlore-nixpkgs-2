From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver: 5.4.2 -> 5.4.3
Date: Mon, 03 Jan 2022 13:33:47 +0000
Message-ID: <148140.c1004096002@nixpkgs.nixlore.dev>
In-Reply-To: <148140@nixpkgs.nixlore.dev>
References: <148140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148140#issuecomment-1004096002
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I ran into "lua: log() works again; broken in 5.4.2 (!1223)", so I'd backport this, if you don't see any good reason not to.
