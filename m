From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 2023.9.0 -> 2023.9.3
Date: Mon, 23 Oct 2023 02:58:51 +0000
Message-ID: <260699.c1774356275@nixpkgs.nixlore.dev>
In-Reply-To: <260699@nixpkgs.nixlore.dev>
References: <260699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260699#issuecomment-1774356275
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 That build error is due to bug in fetching NPM deps, fixed in https://github.com/NixOS/nixpkgs/pull/260011
