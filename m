From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimon-ng: drop qt4
Date: Fri, 02 Apr 2021 11:12:10 +0000
Message-ID: <118145.c812485763@nixpkgs.nixlore.dev>
In-Reply-To: <118145@nixpkgs.nixlore.dev>
References: <118145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118145#issuecomment-812485763
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is mode where it would open a window but this was just plain X11, no QT. I actually don't know why this built against Qt at all.
