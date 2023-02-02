From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.20
Date: Thu, 02 Feb 2023 14:46:05 +0000
Message-ID: <208706.c1413857486@nixpkgs.nixlore.dev>
In-Reply-To: <208706@nixpkgs.nixlore.dev>
References: <208706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208706#issuecomment-1413857486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems vendor hashes are stable this time which makes for a nice change, only need to deal with broken builds and nixosTests.

What about my recent changes to add more pre and post phases? Maybe a good opportunity to check for outfalls.
