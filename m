From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: add assert for verifyCargoDeps
Date: Fri, 19 Feb 2021 03:21:19 +0000
Message-ID: <113053.c781787658@nixpkgs.nixlore.dev>
In-Reply-To: <113053@nixpkgs.nixlore.dev>
References: <113053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113053#issuecomment-781787658
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed the commits that remove `verifyCargoDeps` to master, we add the assert if it sneaks back in again.
