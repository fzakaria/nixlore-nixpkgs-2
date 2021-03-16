From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad-vpn has a hardcoded path for the GUI autostart.
Date: Tue, 16 Mar 2021 17:36:56 +0000
Message-ID: <116401.c800468472@nixpkgs.nixlore.dev>
In-Reply-To: <116401@nixpkgs.nixlore.dev>
References: <116401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116401#issuecomment-800468472
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always use sway and just started it that way on launch so I didn't notice. This will probably, as you said, need a change away from the pre-built package. Right now I'm quite busy, but I'll do it soon. Will tag you in the PR so you can test (as I can't...).

Did the `~/.config/autostart` dir exist before changing the setting?
