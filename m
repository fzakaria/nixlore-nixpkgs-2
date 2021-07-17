From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] putty: 0.74 -> 0.75
Date: Sat, 17 Jul 2021 13:16:11 +0000
Message-ID: <130436.c881897454@nixpkgs.nixlore.dev>
In-Reply-To: <130436@nixpkgs.nixlore.dev>
References: <130436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130436#issuecomment-881897454
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle is there a patch for the CVE? Otherwise I would backport it anyway as it is quite bad for an ssh clients to be spoof-able: https://nvd.nist.gov/vuln/detail/CVE-2021-36367
