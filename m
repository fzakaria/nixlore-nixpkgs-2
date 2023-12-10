From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Add `nixos-rebuild repl`
Date: Sun, 10 Dec 2023 11:10:45 +0000
Message-ID: <242539.r1774013505@nixpkgs.nixlore.dev>
In-Reply-To: <242539@nixpkgs.nixlore.dev>
References: <242539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242539#pullrequestreview-1774013505
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I believe leaving this feature in an unmerged PR would be a waste (and the only alternative) and an obstacle to contributors who want to not only use, but also improve the feature. So I would suggest to merge this soon.

I agree. I feel like there is agreement that there is good value in pushing towards having this `repl` functionality. I haven't tested the new changes, but nothing seems totally new, besides the new comment near the implementation. Should be good to go after CI is green IMO.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
