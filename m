From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move pkg-config into nativeBuildInputs
Date: Thu, 31 Mar 2022 10:15:24 +0000
Message-ID: <166504.c1084373066@nixpkgs.nixlore.dev>
In-Reply-To: <166504@nixpkgs.nixlore.dev>
References: <166504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166504#issuecomment-1084373066
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't make much sense to me if you don't enable `strictDeps` as well.
