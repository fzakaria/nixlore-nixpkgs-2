From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: fix getting a location if the computer has no wifi
Date: Sat, 22 May 2021 12:08:40 +0000
Message-ID: <123593.c846399133@nixpkgs.nixlore.dev>
In-Reply-To: <123593@nixpkgs.nixlore.dev>
References: <123593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123593#issuecomment-846399133
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't really look into the patch as I'm not familiar with geoclue. It seems to revert two commits that were fixing a leak. I don't think I can a make a reasoned call on whether this should be merged or not but I'm OK with closing it.
