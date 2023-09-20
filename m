From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Wed, 20 Sep 2023 08:49:55 +0000
Message-ID: <204713.c1727263125@nixpkgs.nixlore.dev>
In-Reply-To: <204713@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#issuecomment-1727263125
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR isn't needed anymore anyway. We should double check that the original upstream modules really do start the timer, though.
