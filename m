From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-llvm-cov: init at 0.5.0
Date: Mon, 24 Oct 2022 01:56:19 +0000
Message-ID: <197453.c1288302210@nixpkgs.nixlore.dev>
In-Reply-To: <197453@nixpkgs.nixlore.dev>
References: <197453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197453#issuecomment-1288302210
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They also appear to have gotten the tests working while I just ignored them

I just used a less verbose method of disabling just those broken tests there, they're still broken since we don't ship llvm-tools-preview.
