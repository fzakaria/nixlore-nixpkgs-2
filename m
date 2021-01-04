From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx: add VOD-related modules from Kaltura
Date: Mon, 04 Jan 2021 17:04:57 +0000
Message-ID: <108406.c754095735@nixpkgs.nixlore.dev>
In-Reply-To: <108406@nixpkgs.nixlore.dev>
References: <108406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108406#issuecomment-754095735
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, even though there are some recent releases for two of the three modules, some bugfixes and performance improvements didn't make into a release yet. See:

- https://github.com/kaltura/nginx-secure-token-module/commit/e0f5fa410b0784d8783f8c0db74020540155cab9 (only in master)
- https://github.com/kaltura/nginx-vod-module/commit/a5c6825c9ae595d81c143515d3c02e2202abaebe (only in master)
