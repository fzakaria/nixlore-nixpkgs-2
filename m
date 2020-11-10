From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tzdata 2020c update breaks some applications
Date: Tue, 10 Nov 2020 17:05:45 +0000
Message-ID: <103317.c724837269@nixpkgs.nixlore.dev>
In-Reply-To: <103317@nixpkgs.nixlore.dev>
References: <103317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103317#issuecomment-724837269
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, looks like rebuilding directly from master fixes the issue, at least for AWM (I don't feel like compiling all of gnome right now).
Perhaps I should have tried that first.
Thanks for the replies. I will close this on the assumption the fixes will hit the channel soon.
