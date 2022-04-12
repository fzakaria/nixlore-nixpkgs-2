From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad doesn't work on Lenovo Yoga Slim 7 (NixOS)
Date: Tue, 12 Apr 2022 00:15:17 +0000
Message-ID: <167982.c1095723025@nixpkgs.nixlore.dev>
In-Reply-To: <167982@nixpkgs.nixlore.dev>
References: <167982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167982#issuecomment-1095723025
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Wonderful-guy  have you tried `services.xserver.libinput.enable = true`
