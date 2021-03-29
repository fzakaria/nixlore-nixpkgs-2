From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdk14 fails to build
Date: Mon, 29 Mar 2021 20:53:25 +0000
Message-ID: <117897.c809706293@nixpkgs.nixlore.dev>
In-Reply-To: <117897@nixpkgs.nixlore.dev>
References: <117897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117897#issuecomment-809706293
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it started failing because it's no longer cached. The build probably never worked properly outside of the CI server.
