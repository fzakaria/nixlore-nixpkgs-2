From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: ensure all derivations provide python modules
Date: Thu, 27 Oct 2022 07:45:07 +0000
Message-ID: <194205.c1293124320@nixpkgs.nixlore.dev>
In-Reply-To: <194205@nixpkgs.nixlore.dev>
References: <194205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194205#issuecomment-1293124320
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bytecode has differences in filenames, but that would be fixed if we would build wheels as intermediate step and use CA then.
