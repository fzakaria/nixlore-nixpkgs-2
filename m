From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet: using nuget packages with native binaries in them
Date: Fri, 21 Jul 2023 07:34:03 +0000
Message-ID: <181373.c1645119566@nixpkgs.nixlore.dev>
In-Reply-To: <181373@nixpkgs.nixlore.dev>
References: <181373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181373#issuecomment-1645119566
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya @mdarocha @GGG-KILLER 👋. I saw this issue was referenced in [a fixme](https://github.com/NixOS/nixpkgs/commit/f50bf5864827281a50d46269e84f7262694f74d6#diff-74c3ede678a3269904081172f19c772cb1fbef2974871df928073844d357ce22R228) introduced in #187133. Is this something that can now be cleaned up?

https://github.com/NixOS/nixpkgs/blob/f50bf5864827281a50d46269e84f7262694f74d6/pkgs/development/compilers/dotnet/update.sh#L226-L238
