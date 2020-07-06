From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.16 -> 4.4.27
Date: Mon, 06 Jul 2020 15:16:47 +0000
Message-ID: <92252.r443169361@nixpkgs.nixlore.dev>
In-Reply-To: <92252@nixpkgs.nixlore.dev>
References: <92252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92252#pullrequestreview-443169361
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for contributing to nixpkgs :+1: . Could you change the `src` attribute to use `fetchFromGitHub` again? I also added another suggestion to replace a use of `sed` by `substituteInPlace`.
