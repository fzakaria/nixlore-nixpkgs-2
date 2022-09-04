From: "Oro" <Oro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't detect Xbox controllers when already running
Date: Sun, 04 Sep 2022 14:48:46 +0000
Message-ID: <101281.c1236357525@nixpkgs.nixlore.dev>
In-Reply-To: <101281@nixpkgs.nixlore.dev>
References: <101281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101281#issuecomment-1236357525
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as an added datapoint: The Steam Controller is actually one that does not exhibit this issue for me, at least not when wirelessly connected with the Dongle that came with it. 

If I connect it via cable then it is the same as usual, only recognized when restarting steam. Also if connected via dongle and I replug the dongle, the controller only gets recognized when restarting steam. But if the dongle stays put and I shutdown the controller (by holding the Steam button for a few seconds) and start it again it works just fine with steam running. I guess it might be similar to the controller described in https://github.com/NixOS/nixpkgs/issues/101281#issuecomment-1166650649
