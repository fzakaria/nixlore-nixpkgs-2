From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fixup evaluation without allowed aliases
Date: Sun, 27 Nov 2022 09:41:34 +0000
Message-ID: <203213.c1328207443@nixpkgs.nixlore.dev>
In-Reply-To: <203213@nixpkgs.nixlore.dev>
References: <203213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203213#issuecomment-1328207443
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name was even unused in the file, so I just checked that `nixosTests.oci-containers.podman` evals again.
