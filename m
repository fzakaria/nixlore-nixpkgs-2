From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] rtthost: 0.20.0 -> 0.21.0
Date: Sun, 08 Oct 2023 07:28:59 +0000
Message-ID: <259696.c1751947723@nixpkgs.nixlore.dev>
In-Reply-To: <259696@nixpkgs.nixlore.dev>
References: <259696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259696#issuecomment-1751947723
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rtthost 0.21 requires Rust 0.70, while only Rust 0.69 is in 23-05. I withdraw this backport request.
