From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please, update `nixos-unstable` channel, if it is possible - more frequently, so contributors can test and contribute
Date: Mon, 15 Jun 2020 14:32:50 +0000
Message-ID: <90384.c644172256@nixpkgs.nixlore.dev>
In-Reply-To: <90384@nixpkgs.nixlore.dev>
References: <90384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90384#issuecomment-644172256
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know... more Hydra power would help (more frequent evaluations, faster builds of any fixes), and more people watching the channel-critical jobs and doing whatever they need to fix them (sometimes issues are not even related to any nixpkgs commits).  I do watch the jobs relatively frequently, but my paid work isn't really related to any Nix* stuff, so for me it's just free time and I certainly can't seriously promise anything... not sure if someone else would be willing to provide such guarantees to the community for free :-)

Yes, maybe some other technical measures could be implemented to decrease the longest waits (I'm not sure), but first... it holds the same &ndash; someone has to implement them.

BTW, anyone can try newer stuff _easily_ without waiting for channels (or use the small channels) and still get all binaries that are available at that time, but I'll assume all readers of this thread already know about that...
