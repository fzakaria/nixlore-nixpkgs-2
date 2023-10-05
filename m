From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnuradio: general improvements
Date: Thu, 05 Oct 2023 13:41:55 +0000
Message-ID: <257809.c1748927232@nixpkgs.nixlore.dev>
In-Reply-To: <257809@nixpkgs.nixlore.dev>
References: <257809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257809#issuecomment-1748927232
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wierd, all the builds time-out on x86_64-darwin. I barely touched the darwin derivations, as the tests enabled are affecting only Linux, so I feel confident to merge this, also thanks to the approval by @fpletz .
