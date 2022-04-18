From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] man-db: add support for zstd + fix undeclared runtime deps
Date: Mon, 18 Apr 2022 21:14:47 +0000
Message-ID: <121147.c1101773832@nixpkgs.nixlore.dev>
In-Reply-To: <121147@nixpkgs.nixlore.dev>
References: <121147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121147#issuecomment-1101773832
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current PR removed `groff` from the nativeBuildInputs. Maybe it should be added again.
