From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnum4 blocks package build on armv7 architectures
Date: Wed, 18 Jan 2023 05:40:36 +0000
Message-ID: <211120.c1386518478@nixpkgs.nixlore.dev>
In-Reply-To: <211120@nixpkgs.nixlore.dev>
References: <211120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211120#issuecomment-1386518478
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the PR on the native host platform and it _failed_. But I do not have sandbox on.

Given [the comment of @KAction](https://github.com/NixOS/nixpkgs/issues/211120#issuecomment-1384799791), it's not surprising that it would cross build with or without your PR. Are you cross-building or natively building ?
