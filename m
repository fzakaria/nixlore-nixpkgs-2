From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Sun, 28 Jan 2024 14:51:56 +0000
Message-ID: <253713.c1913622820@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1913622820
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposed a script that automatically generates bootstrap script update as:
- https://github.com/NixOS/nixpkgs/pull/284541

Example PR for `i686-unknown-linux-gnu`:
- https://github.com/NixOS/nixpkgs/pull/284542
