From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloat: unstable-2022-09-23 -> unstable-2022-10-25
Date: Wed, 26 Oct 2022 09:27:45 +0000
Message-ID: <197836.r1156170498@nixpkgs.nixlore.dev>
In-Reply-To: <197836@nixpkgs.nixlore.dev>
References: <197836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197836#pullrequestreview-1156170498
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Works well, but it's a breaking change, needs a changelog entry:

https://git.freesoftwareextremist.com/bloat/commit/?id=887ed241d64ba5db3fd3d87194fb5595e5ad7d73

> This is a breaking change, all the existing sessions will stop working.
