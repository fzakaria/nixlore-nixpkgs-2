From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/system: Support pre-activated images
Date: Sat, 10 Jun 2023 13:42:11 +0000
Message-ID: <237040.c1585669811@nixpkgs.nixlore.dev>
In-Reply-To: <237040@nixpkgs.nixlore.dev>
References: <237040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237040#issuecomment-1585669811
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test that tests the feature:

@ofborg test switchTest

... and some other tests

@ofborg test simple
@ofborg test nixos-rebuild-specialisations
