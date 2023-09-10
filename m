From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.fvcore: init at 0.1.5
Date: Sun, 10 Sep 2023 23:34:11 +0000
Message-ID: <215116.r1618950829@nixpkgs.nixlore.dev>
In-Reply-To: <215116@nixpkgs.nixlore.dev>
References: <215116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215116#pullrequestreview-1618950829
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work, and welcome to nixpkgs!

Please rebase and squash your commits into three commits titled as follows:

* `maintainers: add swaddle`
* `python3Packages.iopath: init at 0.1.9`
* `python3Packages.fvcore: init at 0.1.5`

You also need to rebase your changes on top of master, due to merge conflicts
