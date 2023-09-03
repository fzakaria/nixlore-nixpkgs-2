From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS boots to tty1 instead of graphical session
Date: Sun, 03 Sep 2023 13:00:16 +0000
Message-ID: <251974.c1704300117@nixpkgs.nixlore.dev>
In-Reply-To: <251974@nixpkgs.nixlore.dev>
References: <251974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251974#issuecomment-1704300117
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you check whether SDDM actually runs on tty2? Normally it should start on tty7 (upstream default is tty1, and I have a hack to support this on my system, but nixpkgs patches it to tty7).

Above I said:

> I have to manually go to tty2 for the display manager to start.

Do you mean something else that isn't answered by that? What step would I have to take to answer your question?
