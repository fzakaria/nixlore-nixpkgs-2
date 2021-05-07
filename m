From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scikit: random segmentation faults in hydra (
Date: Fri, 07 May 2021 13:50:37 +0000
Message-ID: <121988.c834413885@nixpkgs.nixlore.dev>
In-Reply-To: <121988@nixpkgs.nixlore.dev>
References: <121988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121988#issuecomment-834413885
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good find with the '.' counting! Were you able to determine if it happens only on certain hydra machines? They might be old machines missing certain x86_64 ISA features?
