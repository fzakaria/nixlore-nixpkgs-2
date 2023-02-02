From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zram: use zram-generator
Date: Thu, 02 Feb 2023 03:48:35 +0000
Message-ID: <214103.c1413112896@nixpkgs.nixlore.dev>
In-Reply-To: <214103@nixpkgs.nixlore.dev>
References: <214103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214103#issuecomment-1413112896
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current approach preserved the original module interface as much as possible. While another approach would be revamping the module to bring it closer to what zram-generator expects.
