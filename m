From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plasma5: 5.22.0 -> 5.23.1
Date: Tue, 19 Oct 2021 16:43:49 +0000
Message-ID: <139657.c946907116@nixpkgs.nixlore.dev>
In-Reply-To: <139657@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657#issuecomment-946907116
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrevmatos Could you please test with reverting 763a0014c8f1d69f0b1675e4fc082399f425941a and 4832352d023fdd9546748f33c499034d722382ba
That fixed it for me on unstable where I also had that bug. Didn't test with this PR though.
