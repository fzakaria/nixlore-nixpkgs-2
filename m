From: "funketh" <funketh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord was updated and no longer works (again)
Date: Thu, 06 Aug 2020 19:05:52 +0000
Message-ID: <94806.c670139112@nixpkgs.nixlore.dev>
In-Reply-To: <94806@nixpkgs.nixlore.dev>
References: <94806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94806#issuecomment-670139112
X-GitHub-Login: funketh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem like other package managers have any solution to this (I'm on Arch and while the package was updated quicker there were still ~30 min in which I couldn't update).

Is there any reason why we need to have a human being manually change the hash and version number?
It's probably for security reasons but in cases like these where you already only get a proprietary binary from a central source I don't see what benefit there is over some script on a server auto-updating the hash and version number.
