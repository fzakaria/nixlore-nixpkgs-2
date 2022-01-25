From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strongswan: 5.9.4 -> 5.9.5
Date: Tue, 25 Jan 2022 01:29:53 +0000
Message-ID: <156567.c1020717735@nixpkgs.nixlore.dev>
In-Reply-To: <156567@nixpkgs.nixlore.dev>
References: <156567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156567#issuecomment-1020717735
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MFW this builds on darwin. But it does. Successful for me on macos 10.15.

`nixpkgs-review` also happy, nixos x86_64 & aarch64. `nixosTests.strongswan-swanctl` passes x86_64
