From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocfft: split kernel compilation into separate derivations
Date: Thu, 01 Jun 2023 21:09:17 +0000
Message-ID: <230881.c1572787905@nixpkgs.nixlore.dev>
In-Reply-To: <230881@nixpkgs.nixlore.dev>
References: <230881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230881#issuecomment-1572787905
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting segmentation faults with tests, benchmarks, and samples.
If `torchWithRocm` compiles and runs my benchmark I won't consider it a blocker though.
