From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python unstable 2022-01-13
Date: Sat, 22 Jan 2022 16:32:07 +0000
Message-ID: <154969.c1019303883@nixpkgs.nixlore.dev>
In-Reply-To: <154969@nixpkgs.nixlore.dev>
References: <154969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154969#issuecomment-1019303883
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed ipython 8.0.1 due to https://nvd.nist.gov/vuln/detail/CVE-2022-21699

Don't know if we should also skip the queue with a 7.31.1 (backported fix) though.
