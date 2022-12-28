From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.go gccgo bootstrap
Date: Wed, 28 Dec 2022 10:43:48 +0000
Message-ID: <207681.c1366555018@nixpkgs.nixlore.dev>
In-Reply-To: <207681@nixpkgs.nixlore.dev>
References: <207681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207681#issuecomment-1366555018
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, agreed. If the gccgo bootstrap breaks, we look into running the upstream binaries via gcompat for musl.
