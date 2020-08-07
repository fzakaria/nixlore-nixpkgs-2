From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cot: init at 2.2.1
Date: Fri, 07 Aug 2020 16:19:11 +0000
Message-ID: <94179.c670596798@nixpkgs.nixlore.dev>
In-Reply-To: <94179@nixpkgs.nixlore.dev>
References: <94179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94179#issuecomment-670596798
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I added a note to the `disabledTests` re ovftool and squashed the maintainers commit
I also removed the `checkPhase` so now only `disabledTests` is specified, making it a bit cleaner.

Anything else you can think of?
