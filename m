From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps: couldn't find any versions but yarn install works
Date: Thu, 09 Feb 2023 14:02:31 +0000
Message-ID: <203708.c1424238406@nixpkgs.nixlore.dev>
In-Reply-To: <203708@nixpkgs.nixlore.dev>
References: <203708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203708#issuecomment-1424238406
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know @urandom2 said this occurs in a minimal stdenv as well, but it shouldn't. Do you have logs for that case?

For a quick setup of that, you can use #210814.
