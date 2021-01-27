From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3-dmenu-desktop no longer works
Date: Wed, 27 Jan 2021 13:58:32 +0000
Message-ID: <110852.c768303064@nixpkgs.nixlore.dev>
In-Reply-To: <110852@nixpkgs.nixlore.dev>
References: <110852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110852#issuecomment-768303064
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure this upstream change caused the issue: https://github.com/i3/i3/pull/4013

(Rolled out in nixpkgs via af56bbf6ac976d2c6b887110da84f5d6bf21906d)
