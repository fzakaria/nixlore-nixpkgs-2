From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: ati drivers are no longer supported by any kernel >=4.1
Date: Sat, 22 May 2021 11:42:52 +0000
Message-ID: <123972.c846396194@nixpkgs.nixlore.dev>
In-Reply-To: <123972@nixpkgs.nixlore.dev>
References: <123972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123972#issuecomment-846396194
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/123904.
It may take some time for this to be built by Hydra and the channel to be updated, until then you can rebuild from nixpkgs master.
