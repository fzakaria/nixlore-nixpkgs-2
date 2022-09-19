From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: propagate libiconv on darwin
Date: Mon, 19 Sep 2022 05:45:59 +0000
Message-ID: <190093.r1111720881@nixpkgs.nixlore.dev>
In-Reply-To: <190093@nixpkgs.nixlore.dev>
References: <190093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190093#pullrequestreview-1111720881
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Guess we don't really have a choice here.

Are you planning to remove the unnecessary `libiconv` from packages after this PR is in master?

Reviewed-by: zowoq <zowoq@users.noreply.github.com>
