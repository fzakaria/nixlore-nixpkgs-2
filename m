From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_78: 78.4.0 -> 78.8.0
Date: Wed, 24 Feb 2021 08:35:29 +0000
Message-ID: <114030.c784905138@nixpkgs.nixlore.dev>
In-Reply-To: <114030@nixpkgs.nixlore.dev>
References: <114030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114030#issuecomment-784905138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will be needed to fix build after rustc PR #112792 gets merged, I suggest version bump directly to `78.7.0` before merging.

We can also bump it in another PR to get this merged faster. The complex sed is a bigger concern for me.
