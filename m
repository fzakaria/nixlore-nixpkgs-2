From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_2.nvidia_x11_legacy470: add patch
Date: Tue, 14 Mar 2023 17:55:51 +0000
Message-ID: <220003.c1468569228@nixpkgs.nixlore.dev>
In-Reply-To: <220003@nixpkgs.nixlore.dev>
References: <220003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220003#issuecomment-1468569228
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you use fetchpatch to fetch from (primary) source?
And:
 1. fetch from the specific commit. (PR is mutable but not commit)
 2. leave a comment with PR url at top of it.
