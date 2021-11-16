From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmp: use pname and version
Date: Tue, 16 Nov 2021 23:49:24 +0000
Message-ID: <146306.c970866573@nixpkgs.nixlore.dev>
In-Reply-To: <146306@nixpkgs.nixlore.dev>
References: <146306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146306#issuecomment-970866573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On other such PRs name always got convert to ``${pname}-${version}`` where pname is often converted to the actual string to make the code more readable. Please give me feedback how we want to handle this.
