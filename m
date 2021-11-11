From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmw: 0.46 -> 0.47
Date: Thu, 11 Nov 2021 14:31:13 +0000
Message-ID: <144798.c966349044@nixpkgs.nixlore.dev>
In-Reply-To: <144798@nixpkgs.nixlore.dev>
References: <144798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144798#issuecomment-966349044
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I fixed tes3mp compilation. But I have issue going on a public server (due to a version mismatch). I'll have to fix this later (but doesn't seems worse than the current version). Also added a small patch that would allow ``tes3mp-browser`` to correctly locate the binary (instead of using the one in the current folder).
