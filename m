From: "ctem" <ctem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boot.initrd.luks: add reusePassphrases support for YubiKey 2FA
Date: Sun, 07 Feb 2021 20:16:01 +0000
Message-ID: <107402.c774753113@nixpkgs.nixlore.dev>
In-Reply-To: <107402@nixpkgs.nixlore.dev>
References: <107402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107402#issuecomment-774753113
X-GitHub-Login: ctem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Thank you for your valuable suggestion (and your prior work on this)! Indeed, I had overlooked the SSH use case when submitting this PR. While untested, it’s similar enough to the GPG Card functionality that I would expect it to work as you describe.
