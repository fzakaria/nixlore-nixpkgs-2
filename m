From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: allow mostly-static builds targeting Darwin
Date: Wed, 20 Sep 2023 21:59:59 +0000
Message-ID: <214611.c1728482872@nixpkgs.nixlore.dev>
In-Reply-To: <214611@nixpkgs.nixlore.dev>
References: <214611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214611#issuecomment-1728482872
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fortunately, that should be coming pretty soon.

I have a branch with working x86_64-darwin cross-compilation, which includes mostly-static builds. I need to make sure I didn’t break the stdenv or aarch64-darwin cross-compilation, so it’ll probably be a few days before I can open the PR.
