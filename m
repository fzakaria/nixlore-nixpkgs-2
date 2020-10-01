From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmwareLinuxNonFree: 2020-05-19 -> 2020-09-18
Date: Thu, 01 Oct 2020 12:17:13 +0000
Message-ID: <98420.c702094474@nixpkgs.nixlore.dev>
In-Reply-To: <98420@nixpkgs.nixlore.dev>
References: <98420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98420#issuecomment-702094474
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `sha256` and `outputHash` need to be updated.

Why is this a fixed output derivation in the first place? Does the build process need network access?
