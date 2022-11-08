From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwbuilder: fix build
Date: Tue, 08 Nov 2022 03:20:42 +0000
Message-ID: <200113.c1306572723@nixpkgs.nixlore.dev>
In-Reply-To: <200113@nixpkgs.nixlore.dev>
References: <200113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200113#issuecomment-1306572723
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no mention of ninja in the log so is it even being used?, the time it took to build is also about the same

there's a unused qtbase argument so remove that
