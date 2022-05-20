From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.202 -> 6.0.300
Date: Fri, 20 May 2022 23:55:57 +0000
Message-ID: <173116.r980739273@nixpkgs.nixlore.dev>
In-Reply-To: <173116@nixpkgs.nixlore.dev>
References: <173116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173116#pullrequestreview-980739273
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just a few comments on the ryujinx update script :)

Also, you should put your addition to the maintainer list in a seperate commit, then you can put the addition in `build-dotnet.nix` in the commit bumping it.
