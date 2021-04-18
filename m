From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backport oauth2_proxy: 6.0.0 -> 7.0.1 [security]
Date: Sun, 18 Apr 2021 21:05:21 +0000
Message-ID: <119795.c822061329@nixpkgs.nixlore.dev>
In-Reply-To: <119795@nixpkgs.nixlore.dev>
References: <119795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119795#issuecomment-822061329
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, 7.0.1 should use Go 1.16: https://github.com/oauth2-proxy/oauth2-proxy/pull/1054 (nixpkgs code forces Go 1.15)
