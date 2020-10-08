From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Thu, 08 Oct 2020 17:21:12 +0000
Message-ID: <99956.c705712203@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-705712203
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `python*Packages` typically won't work out of the box, because they require wrapping (https://github.com/NixOS/nixpkgs/pull/83321).
