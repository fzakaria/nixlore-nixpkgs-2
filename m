From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: 1.21.5 -> 1.23.1
Date: Sun, 06 Mar 2022 16:12:11 +0000
Message-ID: <156578.c1059990996@nixpkgs.nixlore.dev>
In-Reply-To: <156578@nixpkgs.nixlore.dev>
References: <156578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156578#issuecomment-1059990996
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suggestion is that the fix for this should be https://github.com/numpy/numpy/commit/258c3ab027dd5b80e1a8140a74d5a891a41b655c, but this is present in 1.22.2 already.

Edit: of course I say a fix for "this", but that should be a fix for "*an* issue caused by that PR". Our issue could be a separate problem with that PR.
