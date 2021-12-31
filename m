From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: Fix tests on darwin
Date: Fri, 31 Dec 2021 17:48:45 +0000
Message-ID: <152728.c1003426241@nixpkgs.nixlore.dev>
In-Reply-To: <152728@nixpkgs.nixlore.dev>
References: <152728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152728#issuecomment-1003426241
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, it seems like hydra is already [successfully building the job](https://hydra.nixos.org/job/nixpkgs/nixpkgs-21.11-darwin/libjxl.x86_64-darwin) without this fix - I'm not sure how. Anyone know if it's due to differences in macos versions or something else?

Unfortunately, I don't know enough about macOS to tell, somebody else will have to answer that question and whether this change is needed/correct.
