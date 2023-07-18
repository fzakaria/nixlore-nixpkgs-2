From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Tue, 18 Jul 2023 10:05:19 +0000
Message-ID: <232414.c1639924181@nixpkgs.nixlore.dev>
In-Reply-To: <232414@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414#issuecomment-1639924181
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there!

This patch was approved some time ago and merged in https://github.com/NixOS/nixpkgs/pull/229472. Please read that description if you haven't, to understand how this is important. 

Then it was reverted in https://github.com/NixOS/nixpkgs/pull/229472#issuecomment-1551131933 due to the release rush.

I think there should be a review here now that there's plenty of time until the next release, so we can find and fix any possibly broken builds in the mean time.

Would somebody please do the review? Thanks!
