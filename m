From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovftool: 4.4.1-16812187 -> 4.5.0-20459872
Date: Wed, 15 Feb 2023 02:29:14 +0000
Message-ID: <214663.c1430664536@nixpkgs.nixlore.dev>
In-Reply-To: <214663@nixpkgs.nixlore.dev>
References: <214663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214663#issuecomment-1430664536
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added an installCheckPhase that uses a handcrafted OVA of NixOS with a 1 MiB root disk containing all zeroes.
