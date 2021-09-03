From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: add optional AVX/FMA optimization flags
Date: Fri, 03 Sep 2021 14:29:34 +0000
Message-ID: <136576.c912582703@nixpkgs.nixlore.dev>
In-Reply-To: <136576@nixpkgs.nixlore.dev>
References: <136576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136576#issuecomment-912582703
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. FFTW profits heavily from AVX optimisation and works very well with it.
