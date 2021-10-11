From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver-text command missing
Date: Mon, 11 Oct 2021 13:50:25 +0000
Message-ID: <141183.c940050550@nixpkgs.nixlore.dev>
In-Reply-To: <141183@nixpkgs.nixlore.dev>
References: <141183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141183#issuecomment-940050550
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xscreensaver-text and others are in $out/libexec/xscreensaver

btw `enableParallelBuilding = true;` speeds up the build of xscreensaver by a lot
