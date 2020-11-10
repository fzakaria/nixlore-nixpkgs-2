From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "lvm2-activation-generator: lvmconfig failed" displayed during boot etc.
Date: Tue, 10 Nov 2020 10:04:28 +0000
Message-ID: <103188.c724599782@nixpkgs.nixlore.dev>
In-Reply-To: <103188@nixpkgs.nixlore.dev>
References: <103188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103188#issuecomment-724599782
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got this error when running `reboot` in the console. It just froze, didn't reboot. Hitting enter put me back into the shell. Doing shutdown -h now worked. Very strange ..

I strongly suspect that your freeze was not caused by this warning message.
