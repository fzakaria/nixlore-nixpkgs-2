From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Tue, 18 May 2021 16:25:35 +0000
Message-ID: <122687.c843324410@nixpkgs.nixlore.dev>
In-Reply-To: <122687@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#issuecomment-843324410
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hate to be a nag, but can you try to nixpkgs-review this again? I just [got a crash](https://gist.github.com/rmcgibbo/569bfe3fbaf316429b7ca1ba866abb6f) that is not obvious to me. Maybe new? Maybe from the recent staging-next cycle? Not sure. Maybe we should just let hydra give it a shot at this point...
