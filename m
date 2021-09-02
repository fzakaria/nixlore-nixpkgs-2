From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] gitlab: 14.1.2 -> 14.2.1
Date: Thu, 02 Sep 2021 21:49:36 +0000
Message-ID: <135969.c912082706@nixpkgs.nixlore.dev>
In-Reply-To: <135969@nixpkgs.nixlore.dev>
References: <135969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135969#issuecomment-912082706
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke something, Merging MRs doesn't work and gitaly throws errors related to grpc. Now checking if it happens on nixos-unstable as well.
