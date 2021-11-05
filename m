From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.sunpy: upgrade and fix build
Date: Fri, 05 Nov 2021 21:43:11 +0000
Message-ID: <144276.c962239953@nixpkgs.nixlore.dev>
In-Reply-To: <144276@nixpkgs.nixlore.dev>
References: <144276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144276#issuecomment-962239953
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what is wrong with spectral-cube. Over 200 failing tests where I don't quickly understand the breakage. Updating it requires an unpackaged dependency, so I don't think I'll fix that packge here and now.
