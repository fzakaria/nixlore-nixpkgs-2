From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-rust: enable more optional features
Date: Mon, 20 Feb 2023 02:27:20 +0000
Message-ID: <214126.c1436215240@nixpkgs.nixlore.dev>
In-Reply-To: <214126@nixpkgs.nixlore.dev>
References: <214126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214126#issuecomment-1436215240
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shadowsocks-rust is the only package that use `cargoBuildFeatures`, maybe this flag is not fully tested.
