From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cocotb: 1.5.1 -> 1.5.2
Date: Fri, 21 May 2021 08:09:15 +0000
Message-ID: <116168.c845750287@nixpkgs.nixlore.dev>
In-Reply-To: <116168@nixpkgs.nixlore.dev>
References: <116168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116168#issuecomment-845750287
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle The `cocotb` builds seem to require `cocotb-bus`, although it is listed as an extra dependency:

* https://github.com/NixOS/nixpkgs/pull/116168/checks?check_run_id=2637389797
* https://github.com/NixOS/nixpkgs/pull/116168/checks?check_run_id=2637389308

Can you please advise?
