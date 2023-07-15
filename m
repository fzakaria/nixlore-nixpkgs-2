From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctest: fix build with clang 16
Date: Sat, 15 Jul 2023 00:09:19 +0000
Message-ID: <243547.c1636575035@nixpkgs.nixlore.dev>
In-Reply-To: <243547@nixpkgs.nixlore.dev>
References: <243547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243547#issuecomment-1636575035
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.xtensor-python fails to build on 23.05, so I don’t think the failure is caused by this change.
