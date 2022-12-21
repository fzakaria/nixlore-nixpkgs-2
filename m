From: "veewee" <veewee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] php: bump packages
Date: Wed, 21 Dec 2022 12:28:41 +0000
Message-ID: <207092.c1361253938@nixpkgs.nixlore.dev>
In-Reply-To: <207092@nixpkgs.nixlore.dev>
References: <207092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207092#issuecomment-1361253938
X-GitHub-Login: veewee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol Added the missing phar to the release as well. The main repo should always contain a phar, since it is also used by phive. But using the shim package is indeed the safest way.
