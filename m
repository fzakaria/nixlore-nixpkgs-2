From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin_2: fix tensorflow-bin_2 on mac
Date: Sun, 04 Apr 2021 07:34:07 +0000
Message-ID: <116496.c812988839@nixpkgs.nixlore.dev>
In-Reply-To: <116496@nixpkgs.nixlore.dev>
References: <116496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116496#issuecomment-812988839
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer @SuperSandro2000 This fixes several important python packages on darwin, and your last review comments, which I addressed, were mostly of an aesthetic nature...I would’ve been okay with you manually applying those changes when I had your attention.

This is my first contribution so would appreciate some feedback. Would splitting this into multiple PRs have made it easier for you? Just wondering for future contributions...seems like “I made some small change and merged your PR” is pretty common in the guix mailing lists, but if each iteration in nixpkgs takes weeks before re-review it puts a lot of emphasis on simplifying the PRs I think.
