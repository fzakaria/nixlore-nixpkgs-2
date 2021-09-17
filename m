From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.8.3 -> 0.9.4
Date: Fri, 17 Sep 2021 23:06:04 +0000
Message-ID: <138313.c922125762@nixpkgs.nixlore.dev>
In-Reply-To: <138313@nixpkgs.nixlore.dev>
References: <138313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138313#issuecomment-922125762
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So.. could this be an embedded copy of the openssl source failing to build because of https://github.com/openssl/openssl/pull/16409 ? (edit: answer - yes - https://github.com/alexcrichton/openssl-src-rs)
