From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.treq: fix aarch64-darwin
Date: Mon, 09 May 2022 21:27:40 +0000
Message-ID: <172117.c1121599890@nixpkgs.nixlore.dev>
In-Reply-To: <172117@nixpkgs.nixlore.dev>
References: <172117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172117#issuecomment-1121599890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And all comes full circle back to [pyca/pyopenssl#873](https://github.com/pyca/pyopenssl/issues/873)

Based on the last comments in the thread:
- We could disable pyopenssl for aarch64-darwin
- We could disable pyopenssl for aarch64-darwin on python 3.9 only
