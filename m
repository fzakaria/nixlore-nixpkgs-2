From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: fix test suite
Date: Tue, 28 Feb 2023 12:37:51 +0000
Message-ID: <218719.c1448109872@nixpkgs.nixlore.dev>
In-Reply-To: <218719@nixpkgs.nixlore.dev>
References: <218719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218719#issuecomment-1448109872
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very curious! I'm wondering if `sandbox = false` had anything to do with it? I found a couple packages that fail when `sandbox = false` but _not_ when `sandbox = true`...
