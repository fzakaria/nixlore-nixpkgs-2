From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 18 Jan 2024 00:13:32 +0000
Message-ID: <190129.c1897533251@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1897533251
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to update the bootstrap dependencies to work with 8.0.1, which was recently merged.

@NickCao you merged the binary upgrade.  Would you be able to take a look at this?

@SuperSandro2000 @JamieMagee I'd appreciate further review from you if possible, since your reviews show outstanding comments.

@ofborg build dotnet8Packages.vmr
