From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.bidict: fix build
Date: Fri, 26 Jun 2020 02:39:32 +0000
Message-ID: <91528.c649919014@nixpkgs.nixlore.dev>
In-Reply-To: <91528@nixpkgs.nixlore.dev>
References: <91528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91528#issuecomment-649919014
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried relaxing version bound on google-music-scripts and updating it, but it's behind on tomlkit, loguru, and pendulum. So it doesn't even run if I do that. I'll let the maintainer @jbaum98 fix that package
