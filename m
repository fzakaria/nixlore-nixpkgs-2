From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Extension X11 Gestures hardcodes Touchegg path
Date: Mon, 13 Sep 2021 11:15:52 +0000
Message-ID: <137621.c918091110@nixpkgs.nixlore.dev>
In-Reply-To: <137621@nixpkgs.nixlore.dev>
References: <137621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137621#issuecomment-918091110
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll see how difficult it is to fix the path. However, I am reluctant to do custom dependencies patches, so I'd block this on #116393.
