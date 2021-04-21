From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to resume from suspend
Date: Wed, 21 Apr 2021 23:49:56 +0000
Message-ID: <119843.c824436789@nixpkgs.nixlore.dev>
In-Reply-To: <119843@nixpkgs.nixlore.dev>
References: <119843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119843#issuecomment-824436789
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this issue on and off with an AMD RX 5700XT and I also believe this is caused by the amdgpu driver.

edit: hibernating/suspending few times is enough to trigger the bug. The number of times I can suspend/hibernate varies before my desktop session is unusable (Sway) and my USB devices stop working.
