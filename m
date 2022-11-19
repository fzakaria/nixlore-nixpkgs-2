From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.63.1 -> 0.64.1
Date: Sat, 19 Nov 2022 13:24:40 +0000
Message-ID: <200240.c1320885394@nixpkgs.nixlore.dev>
In-Reply-To: <200240@nixpkgs.nixlore.dev>
References: <200240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200240#issuecomment-1320885394
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Why is this marked as a draft?

Sorry, should've made a note: I didn't manage to properly test this, so I figured I'd at least open the draft PR as a conversation starter :)

> 2. This should target staging

Yes, sorry, I suspected as much but lost track of this PR before ofborg reported on the number of rebuilds. Is there a way to count rebuilds without waiting for ofborg?

> 3. Any idea why does the ` ofborg-eval-lib-tests`  CI check fails?

No - hmm, seems OK now that you retargeted to ` staging` ?
