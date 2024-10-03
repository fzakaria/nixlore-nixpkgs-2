From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: explicit (temporary) name for darwin SDK check
Date: Thu, 03 Oct 2024 01:51:58 +0000
Message-ID: <175862.c2390340149@nixpkgs.nixlore.dev>
In-Reply-To: <175862@nixpkgs.nixlore.dev>
References: <175862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175862#issuecomment-2390340149
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still needed? The SDK situation is being improved by https://github.com/NixOS/nixpkgs/pull/346043. After that lands, you can use a newer SDK by adding it to your build inputs.
