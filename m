From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.afdko:_3.5.0_=E2=86=92_3.5.1?=
Date: Wed, 07 Oct 2020 08:00:48 +0000
Message-ID: <98158.c704766107@nixpkgs.nixlore.dev>
In-Reply-To: <98158@nixpkgs.nixlore.dev>
References: <98158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98158#issuecomment-704766107
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would add the patch or disable the offending test. I can look into it but I’m afraid I will not get to it earlier than next week.

> On 6. Oct 2020, at 16:48, roconnor <notifications@github.com> wrote:
>
> ﻿
> This package is broken due to a flaky (date dependent) test. See adobe-type-tools/afdko#1232. Maybe we can either revert this or add a patch from the aforementioned PR?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or unsubscribe.
