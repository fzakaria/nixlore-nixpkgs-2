From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildBazelPackage: fix sandboxed builds on darwin
Date: Mon, 19 Sep 2022 00:48:31 +0000
Message-ID: <147649.c1250429681@nixpkgs.nixlore.dev>
In-Reply-To: <147649@nixpkgs.nixlore.dev>
References: <147649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147649#issuecomment-1250429681
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the issue this is fixing? Is there state leaking through the daemon between different derivations? Is there a way to repro this?
