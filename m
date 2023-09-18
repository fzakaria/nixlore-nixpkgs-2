From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: Fix cross compilation and allow disable of SDL
Date: Mon, 18 Sep 2023 10:56:13 +0000
Message-ID: <253638.c1723176460@nixpkgs.nixlore.dev>
In-Reply-To: <253638@nixpkgs.nixlore.dev>
References: <253638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253638#issuecomment-1723176460
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin you're on darwin right? Could you try to build jimtcl with src set to [this branch](https://github.com/msteveb/jimtcl/tree/tests-timer-reliability) so we can let upstream know if the patch works?
