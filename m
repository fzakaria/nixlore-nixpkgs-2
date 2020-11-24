From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wine update
Date: Tue, 24 Nov 2020 21:14:39 +0000
Message-ID: <104719.c733237297@nixpkgs.nixlore.dev>
In-Reply-To: <104719@nixpkgs.nixlore.dev>
References: <104719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104719#issuecomment-733237297
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters  done! I  also split `patches = []` so stable and unstable can have isolated set of patches.

Will run overnight rebuild of staging to ensure that all good
