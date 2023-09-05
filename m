From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth-oauthlib: fix test failure on Darwin
Date: Tue, 05 Sep 2023 19:44:51 +0000
Message-ID: <253338.c1707215177@nixpkgs.nixlore.dev>
In-Reply-To: <253338@nixpkgs.nixlore.dev>
References: <253338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253338#issuecomment-1707215177
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3Packages.google-auth-oauthlib python3Packages.google-auth-oauthlib.passthru.tests
