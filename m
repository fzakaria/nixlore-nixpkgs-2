From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow overriding disabled packages
Date: Thu, 02 Feb 2023 15:22:30 +0000
Message-ID: <214189.c1413917120@nixpkgs.nixlore.dev>
In-Reply-To: <214189@nixpkgs.nixlore.dev>
References: <214189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214189#issuecomment-1413917120
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! This will for sure make users happy that tried to fix a package in an overlay but could not.

Is there any performance impact to consider by using `extendDerivation`?
