From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [git] fatal: fsmonitor--daemon not supported on this platform
Date: Wed, 12 Jul 2023 15:17:06 +0000
Message-ID: <236562.c1632735283@nixpkgs.nixlore.dev>
In-Reply-To: <236562@nixpkgs.nixlore.dev>
References: <236562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236562#issuecomment-1632735283
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's been implemented for Linux yet which is a bit funny considering this linux-originated project has now more features on non-linux Platforms :D

There is another monitor though: https://github.com/jgavris/rs-git-fsmonitor from the first try I couldn't get it to work.
