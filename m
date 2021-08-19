From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: iperf-2.0.13: 1 advisory [9.8]
Date: Thu, 19 Aug 2021 10:41:10 +0000
Message-ID: <90849.c901806996@nixpkgs.nixlore.dev>
In-Reply-To: <90849@nixpkgs.nixlore.dev>
References: <90849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90849#issuecomment-901806996
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a false positive, iperf2 doesn't use any json parser. Still, it might be good to update this package:  #134784
