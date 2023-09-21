From: "Panadestein" <Panadestein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python-3.10-qtile-0.22.1
Date: Thu, 21 Sep 2023 20:31:26 +0000
Message-ID: <252769.c1730256536@nixpkgs.nixlore.dev>
In-Reply-To: <252769@nixpkgs.nixlore.dev>
References: <252769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252769#issuecomment-1730256536
X-GitHub-Login: Panadestein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nieomylnieja  I was checking for critical errors `journalctl -p 3 -xb`, and this error is definitely not there. But thanks for sharing, I should have look in the full logs. Unfortunately, the solution proposed by @0xfabio did not work for me out of the box, I haven't had the time to investigate further. Did you in the meantime found a workaround?
