From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: warn about use of inherited lib
Date: Sat, 30 Jan 2021 21:17:29 +0000
Message-ID: <111284.r579814938@nixpkgs.nixlore.dev>
In-Reply-To: <111284@nixpkgs.nixlore.dev>
References: <111284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111284#pullrequestreview-579814938
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Keep in mind CI has failed deprecation warnings before, with things like `==` forcing the thunks for otherwise unaccessed attributes, but I hope this one will work out :).

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
