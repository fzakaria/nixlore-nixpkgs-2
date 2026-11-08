From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.verbose` does not affect stage-2, no way to reduce output of stage-2
Date: Sun, 08 Nov 2026 19:58:01 +0000
Message-ID: <157349.c6726361980@nixpkgs.nixlore.dev>
In-Reply-To: <157349@nixpkgs.nixlore.dev>
References: <157349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157349#issuecomment-6726361980
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the scripted stage 1 has been removed in https://github.com/NixOS/nixpkgs/pull/573038, including the option `boot.initrd.verbose`.

- https://github.com/NixOS/nixpkgs/pull/573038
