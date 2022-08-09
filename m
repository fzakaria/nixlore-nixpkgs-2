From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage: 0.7.0 -> 0.7.3
Date: Tue, 09 Aug 2022 12:54:45 +0000
Message-ID: <185770.c1209345710@nixpkgs.nixlore.dev>
In-Reply-To: <185770@nixpkgs.nixlore.dev>
References: <185770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185770#issuecomment-1209345710
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review, I addressed your suggestions in [047b6dd](https://github.com/NixOS/nixpkgs/pull/185770/commits/047b6dd59aa9af2f04a6ae5b65085c888e193dbd). I had to add `k2v` to `checkFeatures` to make the integration tests pass.
