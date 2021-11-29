From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: 2.5pre20211007 -> 2.5pre20211126
Date: Mon, 29 Nov 2021 15:30:11 +0000
Message-ID: <147376.c981744950@nixpkgs.nixlore.dev>
In-Reply-To: <147376@nixpkgs.nixlore.dev>
References: <147376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147376#issuecomment-981744950
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it was the case with nixUnstable being Nix 2.4pre, I added a backport-label now to also give users of stable NixOS a chance to test unstable Nix. In the end the attribute is already called `Unstable`, so this should be fine IMHO.

EDIT: OK, github only refreshed the status of the PR but didn't show me the messages up until I posted that one. I guess we should wait a bit witht he backprot then :)
