From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] haskell: remove obsolete overrides
Date: Thu, 25 Jun 2020 05:34:52 +0000
Message-ID: <91435.c649229766@nixpkgs.nixlore.dev>
In-Reply-To: <91435@nixpkgs.nixlore.dev>
References: <91435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91435#issuecomment-649229766
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svmhdvn Thanks for working on this!

> Would this be better to split up into multiple PRs, perhaps one PR per override removal? Or would you prefer it to be in one large PR?

It doesn't _really_ matter, but it is generally easier to review PRs that affect less packages.

However, sending one PR per package is somewhat annoying for the person creating PRs, so maybe 3 to 5 overrides per PR is a good compromise?
