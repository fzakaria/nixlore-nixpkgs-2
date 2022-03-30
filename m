From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.2.0 -> 7.0.0
Date: Wed, 30 Mar 2022 13:37:53 +0000
Message-ID: <165291.c1083152111@nixpkgs.nixlore.dev>
In-Reply-To: <165291@nixpkgs.nixlore.dev>
References: <165291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165291#issuecomment-1083152111
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming that the latest commit on my branch (https://github.com/willcohen/nixpkgs/commits/qemu-7-darwin) off of this PR results in a successful build and working binary on darwin. It's the same as the commit mentioned above, with the added change of updating to `v7.0.0-rc2`, which incorporates the fix for the issue mentioned above.
