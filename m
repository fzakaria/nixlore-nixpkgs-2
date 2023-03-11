From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.11] redis: 7.0.8 -> 7.0.9
Date: Sat, 11 Mar 2023 11:07:19 +0000
Message-ID: <219445.c1464887009@nixpkgs.nixlore.dev>
In-Reply-To: <219445@nixpkgs.nixlore.dev>
References: <219445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219445#issuecomment-1464887009
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is flaky, it is a known upstream issue that has been fixed https://github.com/redis/redis/issues/11868. I'm going to pull the patch to make OfBorg happy.
