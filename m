From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] onionshare: 2.3.1 -> 2.4
Date: Tue, 05 Oct 2021 20:10:33 +0000
Message-ID: <140661.c934758186@nixpkgs.nixlore.dev>
In-Reply-To: <140661@nixpkgs.nixlore.dev>
References: <140661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140661#issuecomment-934758186
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds, but for some reason uses stem 1.8.0 instead of 1.8.1 and hits this [known issue](https://github.com/NixOS/nixpkgs/pull/139606#issuecomment-927694947). see the closure.
