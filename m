From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nbconvert: include templates in search paths
Date: Sat, 20 Mar 2021 10:28:34 +0000
Message-ID: <116937.c803286880@nixpkgs.nixlore.dev>
In-Reply-To: <116937@nixpkgs.nixlore.dev>
References: <116937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116937#issuecomment-803286880
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The paths are correct when `withPackages` is used. Still, it makes sense to want having this work when using nbconvert directly.
