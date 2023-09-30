From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can `services.xserver.xkbOptions` be an attrset?
Date: Sat, 30 Sep 2023 07:34:33 +0000
Message-ID: <257817.c1741705042@nixpkgs.nixlore.dev>
In-Reply-To: <257817@nixpkgs.nixlore.dev>
References: <257817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257817#issuecomment-1741705042
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a few other xkb options so if this is done they should be moved to `xserver.xkb`, `xkbOptions` would be `xkb.options`.
