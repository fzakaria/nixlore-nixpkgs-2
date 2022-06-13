From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etebase-server: 0.8.3 -> 0.9.1
Date: Mon, 13 Jun 2022 19:56:17 +0000
Message-ID: <177545.c1154369410@nixpkgs.nixlore.dev>
In-Reply-To: <177545@nixpkgs.nixlore.dev>
References: <177545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177545#issuecomment-1154369410
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also just noticed that some packages use `enableLdap`/`enableLDAP` instead of `withLdap`/`withLDAP`.
And the capitalisation is also mixed 😅.
