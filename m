From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: cherry-pick fix for CVE-2023-4911 "Looney Tunables"
Date: Tue, 03 Oct 2023 21:39:29 +0000
Message-ID: <258856.r1656174653@nixpkgs.nixlore.dev>
In-Reply-To: <258856@nixpkgs.nixlore.dev>
References: <258856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258856#pullrequestreview-1656174653
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Patch matches the relevant part of https://sourceware.org/git/?p=glibc.git;a=commit;h=1056e5b4c3f2d90ed2b4a55f96add28da2f4c8fa "tunables: Terminate if end of input is reached (CVE-2023-4911)"

Thanks!

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
