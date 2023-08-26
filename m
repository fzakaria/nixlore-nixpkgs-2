From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Allow changing the patch command
Date: Sat, 26 Aug 2023 20:15:20 +0000
Message-ID: <251622.c1694494155@nixpkgs.nixlore.dev>
In-Reply-To: <251622@nixpkgs.nixlore.dev>
References: <251622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251622#issuecomment-1694494155
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that is tracked in https://github.com/NixOS/nixpkgs/issues/32084. You can try to use `fetchpatch2`.
