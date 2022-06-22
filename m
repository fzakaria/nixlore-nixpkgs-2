From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvc: add missing dependency for GCS support
Date: Wed, 22 Jun 2022 07:01:40 +0000
Message-ID: <178263.c1162724262@nixpkgs.nixlore.dev>
In-Reply-To: <178263@nixpkgs.nixlore.dev>
References: <178263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178263#issuecomment-1162724262
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/175885 is the issue for this. Adding `gcsfs` was blocked by the last `python-updates` run.
