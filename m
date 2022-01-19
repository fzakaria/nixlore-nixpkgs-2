From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: 3.70 -> 5.40
Date: Wed, 19 Jan 2022 19:24:10 +0000
Message-ID: <155685.c1016793595@nixpkgs.nixlore.dev>
In-Reply-To: <155685@nixpkgs.nixlore.dev>
References: <155685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155685#issuecomment-1016793595
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl most likely, yes.  There are a large number of printers supported with these drivers, and I've only tested with the one I have access to, which did not require the the preload patching done for 3.70 (nor the updated patching performed in #79689 ), but there's always a chance that there is a printer which might need it.
