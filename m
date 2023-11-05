From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [osu-lazer] The game cannot detect the tablet.
Date: Sun, 05 Nov 2023 11:47:01 +0000
Message-ID: <146636.c1793713989@nixpkgs.nixlore.dev>
In-Reply-To: <146636@nixpkgs.nixlore.dev>
References: <146636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146636#issuecomment-1793713989
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did also test with it disabled. I know that it is broken. It just doesn't make any difference (since osu is not handling the tablet!).

Well, not sure then, but very unlikely to be a package issue.

And osu does detect the tablet if blacklist the kernel modules, that is this issue in question. So I see no reason to keep it open.
