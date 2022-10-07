From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: unstable-2022-08-22 -> unstable-2022-07-08
Date: Fri, 07 Oct 2022 14:06:03 +0000
Message-ID: <194910.c1271643282@nixpkgs.nixlore.dev>
In-Reply-To: <194910@nixpkgs.nixlore.dev>
References: <194910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194910#issuecomment-1271643282
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 The reason it's a bit messy is because I did the cleanup when drafting the update that shouldn't have been merged (which has breaking changes, it's not just a version bump), so by reverting it, it did an "anti-cleanup".
Would it be better if I squash the two commits instead?
