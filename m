From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmTools: set msize to 128KiB
Date: Sat, 20 Nov 2021 19:08:26 +0000
Message-ID: <146783.c974697365@nixpkgs.nixlore.dev>
In-Reply-To: <146783@nixpkgs.nixlore.dev>
References: <146783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146783#issuecomment-974697365
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still results in the same issue with the hibernate test. The `memorySize` still has to be increased.
