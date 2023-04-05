From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip.sh: preserve file dates
Date: Wed, 05 Apr 2023 11:43:05 +0000
Message-ID: <224669.c1497347542@nixpkgs.nixlore.dev>
In-Reply-To: <224669@nixpkgs.nixlore.dev>
References: <224669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224669#issuecomment-1497347542
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's see if darwin can build any packages at all as a cheap test:

@ofborg build stdenv
