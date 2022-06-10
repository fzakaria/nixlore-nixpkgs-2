From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid: 1.2.0 -> 1.2.1
Date: Fri, 10 Jun 2022 13:15:07 +0000
Message-ID: <176414.c1152349041@nixpkgs.nixlore.dev>
In-Reply-To: <176414@nixpkgs.nixlore.dev>
References: <176414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176414#issuecomment-1152349041
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me. The version is required for kernels `>= 5.18` as `ashmem` has been removed.
