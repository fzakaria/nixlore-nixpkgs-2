From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg-config: fixes for prefixed pkg-config
Date: Thu, 09 Jun 2022 22:17:01 +0000
Message-ID: <176952.r1002063346@nixpkgs.nixlore.dev>
In-Reply-To: <176952@nixpkgs.nixlore.dev>
References: <176952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176952#pullrequestreview-1002063346
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Neat idea! Unlike the other wrappers, this doesn't also expose the underlying thing, so it won't leak through.

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
