From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xanmod-kernels: add STABLE and EDGE variants
Date: Mon, 28 Mar 2022 13:01:35 +0000
Message-ID: <165257.c1080620358@nixpkgs.nixlore.dev>
In-Reply-To: <165257@nixpkgs.nixlore.dev>
References: <165257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165257#issuecomment-1080620358
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, that's an issue. This change needs to be backported.

It's not only this change, but a lot of previous changes as well. At the moment nixos stable has xanmod kernel of version 5.15.2, while master has 5.15.31. So I guess this has to be backported manually :)
