From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenith: re-enable aarch64-darwin
Date: Tue, 28 Jun 2022 00:43:15 +0000
Message-ID: <179269.c1168083589@nixpkgs.nixlore.dev>
In-Reply-To: <179269@nixpkgs.nixlore.dev>
References: <179269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179269#issuecomment-1168083589
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, looks like this enabled builds on `aarch64-linux` which was not the intention. What's the best way to limit that, idiomatically?
