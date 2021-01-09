From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen fails to build on unstable
Date: Sat, 09 Jan 2021 19:57:18 +0000
Message-ID: <108479.c757358943@nixpkgs.nixlore.dev>
In-Reply-To: <108479@nixpkgs.nixlore.dev>
References: <108479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108479#issuecomment-757358943
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bryanasdev000 I submitted a PR to remove Xen from libguestfs: https://github.com/NixOS/nixpkgs/pull/108882

I needed to change autoconf to version 2.64.
