From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pjsip: add tests and darwin compatiblity
Date: Wed, 05 Apr 2023 09:48:14 +0000
Message-ID: <224482.c1497213871@nixpkgs.nixlore.dev>
In-Reply-To: <224482@nixpkgs.nixlore.dev>
References: <224482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224482#issuecomment-1497213871
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/ofborg was able to run the tests on aarch64-darwin and x86_64-darwin. This includes running `pjsua --version`.

A colleague was able to run this test (and binary) successfully as well.

@LnL7 @olynch Could you have a look for review / merge?
