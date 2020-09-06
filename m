From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Qt 5.15.0
Date: Sun, 06 Sep 2020 14:26:36 +0000
Message-ID: <97242.c687804013@nixpkgs.nixlore.dev>
In-Reply-To: <97242@nixpkgs.nixlore.dev>
References: <97242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97242#issuecomment-687804013
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`plasma-wayland-protocols` was also pinned to the latest version of Qt, giving a mixed version dependency.

Running Plasma on a non-default Qt version seems to be a good exercise for flushing out bugs, if nothing else!
