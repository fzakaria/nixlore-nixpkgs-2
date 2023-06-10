From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/system: Support pre-activated images
Date: Sat, 10 Jun 2023 17:00:52 +0000
Message-ID: <237040.c1585735733@nixpkgs.nixlore.dev>
In-Reply-To: <237040@nixpkgs.nixlore.dev>
References: <237040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237040#issuecomment-1585735733
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has uncovered some previously broken tests, but works with my fixes applied:

 - https://github.com/NixOS/nixpkgs/pull/237069
 - https://github.com/NixOS/nixpkgs/pull/237063

Don't know how to fix (but not a blocker):

 - https://github.com/NixOS/nixpkgs/issues/237073
