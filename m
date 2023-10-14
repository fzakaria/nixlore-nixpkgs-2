From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llpp: fix build
Date: Sat, 14 Oct 2023 04:03:57 +0000
Message-ID: <260982.r1677735511@nixpkgs.nixlore.dev>
In-Reply-To: <260982@nixpkgs.nixlore.dev>
References: <260982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260982#pullrequestreview-1677735511
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This has the same issue as https://github.com/NixOS/nixpkgs/issues/260888 where running without arguments give `Fatal error: exception Invalid_argument("index out of bounds")`, but it does make this useful again, thanks!

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
