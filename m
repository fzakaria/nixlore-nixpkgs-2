From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mariadb-connector-c libraries
Date: Fri, 20 Jan 2023 13:47:10 +0000
Message-ID: <211772.c1398420087@nixpkgs.nixlore.dev>
In-Reply-To: <211772@nixpkgs.nixlore.dev>
References: <211772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211772#issuecomment-1398420087
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need three versions of this in nixpkgs? They all seem supported upstream, so that's good, but they're unused in nixpkgs and I'm not sure many downstream users still need `mariadb-connector-c_3_1`.

Although I'm not strongly opposed to having them.
