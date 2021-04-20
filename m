From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-media-sdk: 20.4.1 -> 20.5.1
Date: Tue, 20 Apr 2021 01:08:10 +0000
Message-ID: <116190.c822895566@nixpkgs.nixlore.dev>
In-Reply-To: <116190@nixpkgs.nixlore.dev>
References: <116190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116190#issuecomment-822895566
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was testing on NixOS 20.09 when I encountered the issue in #106708. Testing on NixOS unstable solved the issue, so I assume there're compatibility problems with older versions of the Intel graphics drivers.
