From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etcd: Fix mapping of clientCertAuth option
Date: Wed, 24 May 2023 03:23:02 +0000
Message-ID: <231307.c1560405729@nixpkgs.nixlore.dev>
In-Reply-To: <231307@nixpkgs.nixlore.dev>
References: <231307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231307#issuecomment-1560405729
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the `etcd-cluster` test, fixed in https://github.com/NixOS/nixpkgs/pull/233726.
