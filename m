From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gcc13: always mangle __FILE__ into invalid store path
Date: Sun, 24 Sep 2023 09:36:16 +0000
Message-ID: <255192.r1641028427@nixpkgs.nixlore.dev>
In-Reply-To: <255192@nixpkgs.nixlore.dev>
References: <255192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255192#pullrequestreview-1641028427
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is a fine solution and it probably won't hurt any users outside. __FILE__ is mostly an indication anyway.

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
