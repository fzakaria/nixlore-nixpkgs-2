From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BreakTimer
Date: Tue, 04 May 2021 08:01:46 +0000
Message-ID: <121600.c831755527@nixpkgs.nixlore.dev>
In-Reply-To: <121600@nixpkgs.nixlore.dev>
References: <121600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121600#issuecomment-831755527
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running an electron app (and therefore a chrome instance) to get a reminder seems like overkill. You can achieve something similar by using ktimer (assuming you're using KDE) for a fraction of the memory.

Quick guide: https://blog.realhe.ro/improvised-pomodoro-technique-timer-on-kde-based-linux/
