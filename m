From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libressl: netcat doesn't work on macos
Date: Mon, 09 Aug 2021 13:22:37 +0000
Message-ID: <101601.c895218603@nixpkgs.nixlore.dev>
In-Reply-To: <101601@nixpkgs.nixlore.dev>
References: <101601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101601#issuecomment-895218603
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other route for BSD netcat on macos is of course https://opensource.apple.com/tarballs/netcat/, but nobody has yet built an `apple-source-releases` derivation for it.
