From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.14.6 -> 1.18.1
Date: Sun, 10 Oct 2021 01:16:27 +0000
Message-ID: <141148.c939386421@nixpkgs.nixlore.dev>
In-Reply-To: <141148@nixpkgs.nixlore.dev>
References: <141148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141148#issuecomment-939386421
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin probably doesn't rely on new Go 1.17 APIs, but definitely doesn't build on linux without 1.17 :(
