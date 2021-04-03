From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curaLulzbot: Move from Python 3.8 back to 3.6 to avoid showstopper bugs
Date: Sat, 03 Apr 2021 15:19:22 +0000
Message-ID: <104205.c812879408@nixpkgs.nixlore.dev>
In-Reply-To: <104205@nixpkgs.nixlore.dev>
References: <104205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104205#issuecomment-812879408
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The 3.6 package set is not tested at all and can break at anytime. As more packages remove support for 3.6 it gets even harder to keep it working, an effort you would have to put in yourself. 3.6 is considered EOL end of this year.

Through EOY seems like a timeline on which I'm reasonably able to make that commitment. If Lulzbot hasn't managed to put out a new release of their Cura fork by the time the newest Python interpreter they support goes EOL, that would seem like an excellent time to call Cura-LE dead.
