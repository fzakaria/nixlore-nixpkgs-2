From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vieb: use p7zip instead precompiled 7z binary
Date: Thu, 30 Sep 2021 15:50:50 +0000
Message-ID: <133151.c931447088@nixpkgs.nixlore.dev>
In-Reply-To: <133151@nixpkgs.nixlore.dev>
References: <133151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133151#issuecomment-931447088
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @gebner and @j-hui, extensions seem to be working now! I tested by deleting `.config/Vieb` and going to the [dark reader firefox extension page](https://addons.mozilla.org/en-US/firefox/addon/darkreader/) and doing `:extension install`. Now google.ca is in dark mode. I also installed Chrome's uBlock Origin and while it seems to block 99% of ads, it doesn't block youtube video ads for some reason.
