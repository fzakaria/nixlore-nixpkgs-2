From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.109.2 -> 0.110.1
Date: Sat, 24 Dec 2022 12:50:23 +0000
Message-ID: <207560.c1364525561@nixpkgs.nixlore.dev>
In-Reply-To: <207560@nixpkgs.nixlore.dev>
References: <207560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207560#issuecomment-1364525561
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Warning: a test defined in passthru.tests did not pass

The update check now happens instantly on startup and it considers not reaching github.com a fatal error.
