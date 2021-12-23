From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotwell: 0.31.3 -> 0.30.14
Date: Thu, 23 Dec 2021 14:38:06 +0000
Message-ID: <141605.c1000346895@nixpkgs.nixlore.dev>
In-Reply-To: <141605@nixpkgs.nixlore.dev>
References: <141605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141605#issuecomment-1000346895
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I genuinely do not see a way forward other than figuring out how to build 0.31.3 and then making it available under a `shotwell_0_31` attr.

Having looked at shotwell's repo today though, the project seems all but abandoned with essentially no commits in the past year. My recommendation is that users migrate to an alternative tool, like digikam or darktable.

I've been a heavy shotwell user for years, so trust that my recommendation does not come lightly, I'm still working on importing all my pictures into darktable and it's a major PITA.
