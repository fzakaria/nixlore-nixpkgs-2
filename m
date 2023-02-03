From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stork: 1.5.0 -> 1.6.0
Date: Fri, 03 Feb 2023 22:09:24 +0000
Message-ID: <214313.c1416465960@nixpkgs.nixlore.dev>
In-Reply-To: <214313@nixpkgs.nixlore.dev>
References: <214313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214313#issuecomment-1416465960
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, see [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#disabling-package-tests-disabling-package-tests).

I've skipped `pretty_print_search_results::tests::display_pretty_search_results_given_output` and the binary seems to work just fine.

It's been already a few weeks since the release of 1.6.0 and that issue, and there haven't been any updates on it yet. Wouldn't these test failures probably be fixed in the next release? Unless I'm missing something, I feel like it'd be better to get the package updated to 1.6.0 now, I mean the binary works.
