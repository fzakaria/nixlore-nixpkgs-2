From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp3: 0.8.0 -> 0.9.0
Date: Tue, 28 Feb 2023 00:28:21 +0000
Message-ID: <218467.c1447337137@nixpkgs.nixlore.dev>
In-Reply-To: <218467@nixpkgs.nixlore.dev>
References: <218467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218467#issuecomment-1447337137
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `curl --http3-only https://www.google.com` and `curl --http3-only -L https://cloudflare.com`, both seem good
