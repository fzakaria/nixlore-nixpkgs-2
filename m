From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Static bioinformatics packages: samtools, megahit, prodigal, and bwa
Date: Wed, 04 May 2022 18:49:51 +0000
Message-ID: <171469.c1117687372@nixpkgs.nixlore.dev>
In-Reply-To: <171469@nixpkgs.nixlore.dev>
References: <171469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171469#issuecomment-1117687372
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben: At least `tebreak` and `octopus-caller` build on my side (`cnvkit` is still running: it seems to be building `openjdk` from scratch). `octopus-caller` did need a lot of time and memory, so I wonder if maybe it timed out for you.

Unless I am missing something, non-static builds should not be affected at all.
