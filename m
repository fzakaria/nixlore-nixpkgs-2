From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: init at unstable-2022-03-24
Date: Tue, 29 Mar 2022 20:26:00 +0000
Message-ID: <164132.r925194667@nixpkgs.nixlore.dev>
In-Reply-To: <164132@nixpkgs.nixlore.dev>
References: <164132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164132#pullrequestreview-925194667
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, <s>haven't tested anymore though</s>. But the substituteInPlace does look like it's correct, so all good.

Tested and works fine now!

Result of `nixpkgs-review pr 164132` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ipfetch

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
