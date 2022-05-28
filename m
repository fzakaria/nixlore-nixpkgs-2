From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pikepdf: fix build on aarch64-darwin
Date: Sat, 28 May 2022 23:50:08 +0000
Message-ID: <175207.c1140345024@nixpkgs.nixlore.dev>
In-Reply-To: <175207@nixpkgs.nixlore.dev>
References: <175207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175207#issuecomment-1140345024
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ocrmypdf is failing due to `PermissionError: [Errno 1] Operation not permitted` running one of its tests

Are there more logs? The ones you posted don't mention `PermissionError`.
