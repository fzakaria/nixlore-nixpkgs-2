From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: remove references to dmd-bootstrap
Date: Mon, 01 Feb 2021 19:42:05 +0000
Message-ID: <111525.c771108955@nixpkgs.nixlore.dev>
In-Reply-To: <111525@nixpkgs.nixlore.dev>
References: <111525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111525#issuecomment-771108955
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not compile, apparently.

Did you investigate what the spurious references are? If it's in debug info, maybe stripping more aggressively works.
