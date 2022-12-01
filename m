From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 01 Dec 2022 16:04:50 +0000
Message-ID: <201859.c1333997017@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1333997017
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you knew about the issue for a year but haven't managed to port the build script to Python 3 in that time? I guess you don't care about the package quite enough.

You know that this is not the point of my comment right?

My point is that the approach in #148779 was flawed, and there are some maintainers that were not pinged about it. So we should do it again in the proper way (using this branch as base and doing an eval).
