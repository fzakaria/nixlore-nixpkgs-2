From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libomxil-bellagio: Fix -Wstringop-truncation error
Date: Tue, 28 Feb 2023 01:15:43 +0000
Message-ID: <218627.c1447411699@nixpkgs.nixlore.dev>
In-Reply-To: <218627@nixpkgs.nixlore.dev>
References: <218627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218627#issuecomment-1447411699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this only a problem ob riscv SMS not other platforms?

It is better to make patches platform independent otherwise they might be forgotten to be relebased.
