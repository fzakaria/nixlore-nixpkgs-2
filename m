From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garble: Update to v0.5.1 and go1.17
Date: Sat, 29 Jan 2022 07:15:20 +0000
Message-ID: <157228.c1024854424@nixpkgs.nixlore.dev>
In-Reply-To: <157228@nixpkgs.nixlore.dev>
References: <157228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157228#issuecomment-1024854424
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `aarch64-linux` on `ofborg` seems fine?

I built it using binfmt emulation. That might be the reason for the failure.
