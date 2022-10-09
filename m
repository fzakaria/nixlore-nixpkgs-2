From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdexExtractor: init at 0.6.0
Date: Sun, 09 Oct 2022 11:04:20 +0000
Message-ID: <138704.c1272516763@nixpkgs.nixlore.dev>
In-Reply-To: <138704@nixpkgs.nixlore.dev>
References: <138704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138704#issuecomment-1272516763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we use https://github.com/anestisb/vdexExtractor/blob/78f283b60ab6991fa27eeaff7d7be16409401c08/src/Makefile#L25 directly? Also please drop the werror in there instead of disabling individual warnings.
