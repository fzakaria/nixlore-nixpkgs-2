From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: [darwin] propagate the security framework
Date: Mon, 27 Jun 2022 07:10:33 +0000
Message-ID: <179298.c1166967094@nixpkgs.nixlore.dev>
In-Reply-To: <179298@nixpkgs.nixlore.dev>
References: <179298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179298#issuecomment-1166967094
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was a little worried by [an old claim](https://github.com/NixOS/nixpkgs/pull/58611) which I don't understand now:
> removes the dependency on the framework while bootstrapping the stdenv
