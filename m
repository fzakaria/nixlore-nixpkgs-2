From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.sip: 5.5.0 -> 6.1.1, pythonPackages.pyqt5: 5.15.2 -> 5.15.4, python3Packages.pyqt-builder: 1.6.0 -> 1.10.1
Date: Thu, 15 Jul 2021 20:25:43 +0000
Message-ID: <123378.c880990298@nixpkgs.nixlore.dev>
In-Reply-To: <123378@nixpkgs.nixlore.dev>
References: <123378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123378#issuecomment-880990298
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this change have retained a `sip_5`?

No, versioned attributes withing `pythonPackages` are not allowed.
