From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OctoPrint build breaks on unstable because of a missing watchdog==0.10.4 dependency
Date: Thu, 04 Feb 2021 19:20:59 +0000
Message-ID: <111810.c773546258@nixpkgs.nixlore.dev>
In-Reply-To: <111810@nixpkgs.nixlore.dev>
References: <111810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111810#issuecomment-773546258
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh it seems I missed https://github.com/NixOS/nixpkgs/commit/7938f40c354de69a08e3ddfdd75f984abf872739 since it hadn't gotten into the unstable {branch,channel} yet. Sorry about that.

Anyhow, it seems the OctoPrint folks aren't budging so I'll close this issue for now.
