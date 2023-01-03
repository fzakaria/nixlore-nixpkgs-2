From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bincopy: 17.11.0 -> 17.14.0
Date: Tue, 03 Jan 2023 18:15:39 +0000
Message-ID: <208563.c1370082587@nixpkgs.nixlore.dev>
In-Reply-To: <208563@nixpkgs.nixlore.dev>
References: <208563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208563#issuecomment-1370082587
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the same error with `pynitrokey` but it is not as a result of this change.

  1 package failed to build:

- pynitrokey

  4 packages built:

- python310Packages.bincopy
- python310Packages.spsdk
- python39Packages.bincopy
- python39Packages.spsdk

There is another PR in progress at https://github.com/NixOS/nixpkgs/pull/195816 addressing this.
