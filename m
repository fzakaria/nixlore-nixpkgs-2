From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/networkd: reimplement useDHCP in a sensible way
Date: Sat, 30 Apr 2022 08:36:48 +0000
Message-ID: <167327.c1113949645@nixpkgs.nixlore.dev>
In-Reply-To: <167327@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327#issuecomment-1113949645
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to have another look at the test, because in spite of some glaring issues (as you've pointed out), it was passing!?

EDIT: Oh, I see, you fixed that too :D
