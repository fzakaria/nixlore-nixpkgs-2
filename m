From: "ZoomRmc" <ZoomRmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (linux_testing_)bcachefs(-tools): 5.9.0-2020.11.20 -> 5.13-2021-07-08
Date: Fri, 09 Jul 2021 13:07:31 +0000
Message-ID: <123765.c877173782@nixpkgs.nixlore.dev>
In-Reply-To: <123765@nixpkgs.nixlore.dev>
References: <123765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123765#issuecomment-877173782
X-GitHub-Login: ZoomRmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SuperSandro, you said above restructuring of the PR can wait till another time, so, what's preventing this being merged currently?

> If you are in a hurry to get something on your system an overlay is always the fastest option.

The unit hasn't been updated for more than half a year, people are running all kinds of fragile overlay constructs and this PR at least provides some standardized way for Nixos users to quickly spin up a fresh kernel.
