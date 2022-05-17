From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.buildPython*: allow overriding of the stdenv
Date: Tue, 17 May 2022 15:44:18 +0000
Message-ID: <173411.c1129030050@nixpkgs.nixlore.dev>
In-Reply-To: <173411@nixpkgs.nixlore.dev>
References: <173411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173411#issuecomment-1129030050
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wish the compiler would go into `nativeBuildInputs` instead, but we're not there. Now, we can at least offer the following possibility to override the compiler.
