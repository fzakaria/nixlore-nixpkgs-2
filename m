From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: YouTube tab crashes in recent Firefox (nixpkgs build only)
Date: Fri, 19 Nov 2021 19:02:30 +0000
Message-ID: <146382.c974330439@nixpkgs.nixlore.dev>
In-Reply-To: <146382@nixpkgs.nixlore.dev>
References: <146382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146382#issuecomment-974330439
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, whatever optimization tricks wp.com is doing here is just confusing things. I'm going to ignore those results for now.
I was able to create a very small poc for the bug that works reliably with the same image, though. (Also posted in the bugzilla thread)
https://buckley310.github.io/nixos_firefox_webp_poc
