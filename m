From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.pikepdf: add patch for CVE-2021-29421
Date: Sun, 18 Apr 2021 21:30:51 +0000
Message-ID: <119787.c822065112@nixpkgs.nixlore.dev>
In-Reply-To: <119787@nixpkgs.nixlore.dev>
References: <119787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119787#issuecomment-822065112
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like you need #110893 ;)

But it's a strange one, because the patch is pure python. Are we sure this doesn't happen occasionally to the existing version?
