From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 3.4.4 -> 4.0.1
Date: Wed, 23 Feb 2022 22:49:55 +0000
Message-ID: <160410.c1049291296@nixpkgs.nixlore.dev>
In-Reply-To: <160410@nixpkgs.nixlore.dev>
References: <160410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160410#issuecomment-1049291296
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped `gvproxy` from this PR as `podman machine` is now broken until it's vm image includes a compatible version of podman, I'll add it in https://github.com/NixOS/nixpkgs/pull/161130 when it is working.
