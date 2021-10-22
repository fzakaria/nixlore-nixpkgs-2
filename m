From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.night-theme-switcher: 50 -> 53
Date: Fri, 22 Oct 2021 08:14:55 +0000
Message-ID: <142346.c949393719@nixpkgs.nixlore.dev>
In-Reply-To: <142346@nixpkgs.nixlore.dev>
References: <142346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142346#issuecomment-949393719
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks fine to me. But I see that we have `night-theme-switcher` already packaged automatically, and with the correct version. Would you mind trying it out and see if the manual packaging can be removed? (You may have to rebase on top of #142215 temporarily)
