From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.backendStdenv: mismatch with stdenv causes libstdc++ errors
Date: Tue, 28 Mar 2023 20:29:00 +0000
Message-ID: <220341.c1487551832@nixpkgs.nixlore.dev>
In-Reply-To: <220341@nixpkgs.nixlore.dev>
References: <220341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220341#issuecomment-1487551832
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker I think we can rename the issue into something more discoverable: "cudaPackages.backendStdenv causes libstdc++ mismatch errors when lagging behind `stdenv`", or "```cuda: libstdc++.so.6: version 'GLIBCXX_3.4.30' not found```"
