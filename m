From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] embree, openimagedenoise: Fix build failure due to TBB split
Date: Fri, 17 Feb 2023 19:41:13 +0000
Message-ID: <216844.c1435148050@nixpkgs.nixlore.dev>
In-Reply-To: <216844@nixpkgs.nixlore.dev>
References: <216844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216844#issuecomment-1435148050
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MultisampledNight I would also look into the openimagedenoise issue, but it only makes sense if @Artturin is OK with that instead of the revert PR. I want to avoid both PRs being merged at the same time resulting in a mess, that's why it's still marked as a draft
