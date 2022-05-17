From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to avoid python packages conflicts when changing stdenv?
Date: Tue, 17 May 2022 15:45:35 +0000
Message-ID: <117065.c1129031415@nixpkgs.nixlore.dev>
In-Reply-To: <117065@nixpkgs.nixlore.dev>
References: <117065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-1129031415
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding the stdenv on a per package base should be possible with https://github.com/NixOS/nixpkgs/pull/173411.
