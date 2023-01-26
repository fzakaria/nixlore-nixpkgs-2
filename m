From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ax99100: fix build on newer kernels
Date: Thu, 26 Jan 2023 12:24:27 +0000
Message-ID: <212634.c1404928453@nixpkgs.nixlore.dev>
In-Reply-To: <212634@nixpkgs.nixlore.dev>
References: <212634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212634#issuecomment-1404928453
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good. Did any effort go into pinging up people to upstream those patches as they seem not only interesting to NixOS users?

Upstream doesn't even have a git repository that I could find. This is the official driver from the hardware manufacturer. Since all the fixes are trivial, I would hope that a new release would fix them. The issue is that there is no driver update for about a year now. :(
