From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Sat, 21 Aug 2021 07:20:56 +0000
Message-ID: <112083.c903074092@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#issuecomment-903074092
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm too busy to champion this PR :(
Some things that help:

 - Use it in practice to validate the design
   - You can `let inherit (import (pr + "/lib")) sources` where `pr` is a pin of this PR's branch.
 - Show your interest and approval
   - :+1: reaction on the PR top
   - Review the PR (can also be a partial review afaic)
 - Promote it in the community
