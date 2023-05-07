From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update repo.json with a new strategy to expire
Date: Sun, 07 May 2023 19:53:31 +0000
Message-ID: <227666.c1537527099@nixpkgs.nixlore.dev>
In-Reply-To: <227666@nixpkgs.nixlore.dev>
References: <227666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227666#issuecomment-1537527099
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen this problem and think this is a good fix actually. Sorry it took me so long to get back to you, my work (where we use androidenv, actually) picked up in the last couple weeks, where we encountered this a couple times while doing build system updates (including nixpkgs).
