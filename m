From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wineWowPackages do not build on darwin x86_64
Date: Tue, 28 Mar 2023 23:42:48 +0000
Message-ID: <137734.c1487746533@nixpkgs.nixlore.dev>
In-Reply-To: <137734@nixpkgs.nixlore.dev>
References: <137734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137734#issuecomment-1487746533
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven’t had a chance to take a look at it, and I’m currently trying to figure out how/what broke when I upgraded to macOS 13.3 yesterday, so I’m not sure when I’ll get a chance. From looking at the Wine bugtracker, it appears it works for some things but is experimental and not quite ready (e.g., https://bugs.winehq.org/show_bug.cgi?id=54367 and https://bugs.winehq.org/show_bug.cgi?id=54442).
