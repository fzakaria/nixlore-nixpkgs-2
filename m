From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: Determine offline whether renewal is due
Date: Mon, 15 Mar 2021 01:12:05 +0000
Message-ID: <114752.c799025153@nixpkgs.nixlore.dev>
In-Reply-To: <114752@nixpkgs.nixlore.dev>
References: <114752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114752#issuecomment-799025153
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we get a merge on this @NixOS/acme ? I don't see any issues with it.

~@roberth Were you able to run the test suite on it?~ EDIT: Reread the description and was reminded of the other bug. I can assume based on the tests that run before the failing ones that this is safe. I am about to PR a fix for those failures.
