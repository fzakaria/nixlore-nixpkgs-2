From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Signal-desktop segfault on startup
Date: Mon, 01 Feb 2021 19:44:03 +0000
Message-ID: <111593.c771110064@nixpkgs.nixlore.dev>
In-Reply-To: <111593@nixpkgs.nixlore.dev>
References: <111593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111593#issuecomment-771110064
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your comment. Ohh I think I understood the issue, and it's related to this issue [here](https://github.com/NixOS/nixpkgs/issues/110494): sometimes all my open applications "lose access to X11" and it's hard to notice, except when I get errors when running any graphical application. So my bad, the problem is not on signal-desktop. Sorry, and thanks for your quick answer!
