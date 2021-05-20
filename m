From: "drishal" <drishal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation Iso dropping into grub prompt on boot
Date: Thu, 20 May 2021 11:02:34 +0000
Message-ID: <123376.c844984213@nixpkgs.nixlore.dev>
In-Reply-To: <123376@nixpkgs.nixlore.dev>
References: <123376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123376#issuecomment-844984213
X-GitHub-Login: drishal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm I can boot using this method: https://szymonkrajewski.pl/how-to-boot-system-from-usb-using-grub/
seems something changed between the way grub is handled  between 20.09 and 21.05 causes  lenovo bios not to find something and instead lands on the grub prompt?
