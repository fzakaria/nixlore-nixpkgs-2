From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] survex: init at 1.2.44
Date: Thu, 10 Jun 2021 19:27:19 +0000
Message-ID: <126145.c858954380@nixpkgs.nixlore.dev>
In-Reply-To: <126145@nixpkgs.nixlore.dev>
References: <126145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126145#issuecomment-858954380
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unscii: Fixed Darwin build`, because it had the same shebang -> wrapper issue with its `perl.withPackages` that survex had.
