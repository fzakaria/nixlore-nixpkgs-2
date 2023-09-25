From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: add goPlatform for Go packages
Date: Mon, 25 Sep 2023 14:14:03 +0000
Message-ID: <256761.c1733797243@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761#issuecomment-1733797243
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We got rid of `rustPlatform`; we don't want a `goPlatform`. I'll try to work with @alyssais to explain how we got to the current design for Rust so mistakes don't have to be repeated/relearned.
