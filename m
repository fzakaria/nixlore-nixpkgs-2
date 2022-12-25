From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2022-12-05 -> 2022-12-23
Date: Sun, 25 Dec 2022 08:13:43 +0000
Message-ID: <207649.r1229715524@nixpkgs.nixlore.dev>
In-Reply-To: <207649@nixpkgs.nixlore.dev>
References: <207649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207649#pullrequestreview-1229715524
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this should be fairly safe. Exiting when there's issues with the DB is a lot nicer than what was happening before, I did run into that before (in OOM situations).

Also, ofborg got it right at once, woo!

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
