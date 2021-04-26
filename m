From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.iso8601: switch to pytestCheckHook
Date: Mon, 26 Apr 2021 18:25:11 +0000
Message-ID: <120698.c827052535@nixpkgs.nixlore.dev>
In-Reply-To: <120698@nixpkgs.nixlore.dev>
References: <120698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120698#issuecomment-827052535
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this does not change the package, it should not break other packages that depend on it.
