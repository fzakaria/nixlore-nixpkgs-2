From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] xmlsec: fix build in darwin sandbox, make tests (more) reproducible
Date: Thu, 26 Nov 2020 07:47:45 +0000
Message-ID: <102188.c734133331@nixpkgs.nixlore.dev>
In-Reply-To: <102188@nixpkgs.nixlore.dev>
References: <102188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102188#issuecomment-734133331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102188` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- bareos
- krunner-pass

  6 packages built:

- matrix-synapse
- oathToolkit
- passExtensions.pass-otp
- python37Packages.pysaml2
- python38Packages.pysaml2
- xmlsec
