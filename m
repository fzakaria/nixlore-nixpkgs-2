From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Refactor alsa-project programs
Date: Mon, 28 Jun 2021 08:48:00 +0000
Message-ID: <126440.c869497635@nixpkgs.nixlore.dev>
In-Reply-To: <126440@nixpkgs.nixlore.dev>
References: <126440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126440#issuecomment-869497635
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, these are breaking changes we should not backport. We could potentially add the new names as aliases for those looking to ease the transition to 21.11.

> On 28. Jun 2021, at 09:24, Pol Dellaiera ***@***.***> wrote:
> 
> ﻿
> Hi, is this something we need to backport to release-21.05
> 
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub, or unsubscribe.
