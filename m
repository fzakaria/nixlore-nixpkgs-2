From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 5.1.0 -> 5.2.0
Date: Thu, 17 Dec 2020 17:20:50 +0000
Message-ID: <106988.c747580230@nixpkgs.nixlore.dev>
In-Reply-To: <106988@nixpkgs.nixlore.dev>
References: <106988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106988#issuecomment-747580230
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm not sure what's going on because `patchelf` shouldn't actually be necessary for qemu at all? fwiw I hacked around it using patchelf and have been running qemu 5.2.0 for the past few days without issue, but it would be nice to figure out what's actually going on here.
