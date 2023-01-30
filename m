From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alt-ergo: fix src URL
Date: Mon, 30 Jan 2023 07:34:08 +0000
Message-ID: <213520.c1408121450@nixpkgs.nixlore.dev>
In-Reply-To: <213520@nixpkgs.nixlore.dev>
References: <213520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213520#issuecomment-1408121450
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we can set `rev = "refs/tags/${version}";`, to avoid confusion between [a branch with name 2.4.2](https://github.com/OCamlPro/alt-ergo/tree/2.4.2) and a tag.
