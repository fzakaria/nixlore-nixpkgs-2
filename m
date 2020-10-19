From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] agdaPackages.standard-library: 1.3 -> 1.4
Date: Mon, 19 Oct 2020 09:01:46 +0000
Message-ID: <98199.c711881103@nixpkgs.nixlore.dev>
In-Reply-To: <98199@nixpkgs.nixlore.dev>
References: <98199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98199#issuecomment-711881103
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No other packages are broken. I updated `agda-stdlib`, `agda-categories`, `generic` to latest released versions.

I believe we should merge this as-is, and not bump the other packages. That should be a separate MR, if at all necessary.
