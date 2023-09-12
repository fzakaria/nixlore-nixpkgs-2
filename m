From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.0.4 -> 8.1.0
Date: Tue, 12 Sep 2023 05:40:52 +0000
Message-ID: <251154.c1715005800@nixpkgs.nixlore.dev>
In-Reply-To: <251154@nixpkgs.nixlore.dev>
References: <251154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251154#issuecomment-1715005800
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qemu update from 8.0.4 to 8.1.0 includes a fix for CVE https://nvd.nist.gov/vuln/detail/CVE-2023-40360. @risicle , @alyssais : does this justify a backport to 23.05?
