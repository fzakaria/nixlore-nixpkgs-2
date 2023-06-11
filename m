From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Use separate bin output for multiple packages
Date: Sun, 11 Jun 2023 13:56:01 +0000
Message-ID: <237028.c1586175984@nixpkgs.nixlore.dev>
In-Reply-To: <237028@nixpkgs.nixlore.dev>
References: <237028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237028#issuecomment-1586175984
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, although I am uncertain what and where in the manual. The message would be something like "For some Haskell packages, you need to use `lib.getBin` when using them in a string"?
