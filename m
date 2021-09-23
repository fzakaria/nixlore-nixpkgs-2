From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: fix libudev handling in fhs-env
Date: Thu, 23 Sep 2021 10:41:04 +0000
Message-ID: <138969.c925696769@nixpkgs.nixlore.dev>
In-Reply-To: <138969@nixpkgs.nixlore.dev>
References: <138969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138969#issuecomment-925696769
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin I don't know if this fix is useful elsewhere, that Steam controller issue seems relevant but I can't test it. Maybe someone in that issue can try to apply the same fix and if it works then we can do as you suggested, but I'd prefer to do it in a follow-up PR so that we can merge this one sooner.
