From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.containers-{ip,imperative} are failing on master
Date: Sun, 03 Apr 2022 06:02:27 +0000
Message-ID: <167001.c1086783365@nixpkgs.nixlore.dev>
In-Reply-To: <167001@nixpkgs.nixlore.dev>
References: <167001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167001#issuecomment-1086783365
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert for now in order to get the zlib update to `unstable-small`?  (also needs merging `staging-next` and maybe fixing additional stuff)
