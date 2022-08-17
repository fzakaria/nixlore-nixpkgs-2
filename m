From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Wed, 17 Aug 2022 16:41:46 +0000
Message-ID: <187133.c1218258614@nixpkgs.nixlore.dev>
In-Reply-To: <187133@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#issuecomment-1218258614
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to change the updater script because the .NET runtime and ASP.NET Core versions do not always match (as is the case for this preview release).

Also took the chance to update the commit message.

Still checking if there are new SDK packages.
