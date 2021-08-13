From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] footswitch: init at unstable-2021-03-17
Date: Fri, 13 Aug 2021 09:41:44 +0000
Message-ID: <133691.r729432173@nixpkgs.nixlore.dev>
In-Reply-To: <133691@nixpkgs.nixlore.dev>
References: <133691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133691#pullrequestreview-729432173
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I left a suggestion about attribute ordering and the version format. Also, the commit message should be formatted `footswitch: init at unstable-2021-03-17` (cf. [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/d3841d1e7bcfe061800816f1b414288bc04b4663/CONTRIBUTING.md#submitting-changes)).

Otherwise the package builds and executing the binary shows the usage help, though I don’t have the hardware to test its functionality.
