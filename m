From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.74.0 -> 7.76.1
Date: Mon, 05 Apr 2021 17:09:00 +0000
Message-ID: <118128.c813509550@nixpkgs.nixlore.dev>
In-Reply-To: <118128@nixpkgs.nixlore.dev>
References: <118128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118128#issuecomment-813509550
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we've already patched against the security vulnerability, it might be worth waiting for 7.76.1, which landing on the 14th; it fixes some HTTP/2 regressions in 7.76.0: https://curl.se/dev/release-notes.html
