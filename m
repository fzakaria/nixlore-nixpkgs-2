From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 0.15.0 -> 0.17.0
Date: Mon, 25 Jul 2022 22:39:47 +0000
Message-ID: <182883.c1194726603@nixpkgs.nixlore.dev>
In-Reply-To: <182883@nixpkgs.nixlore.dev>
References: <182883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182883#issuecomment-1194726603
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should supposedly fix SIGILL on devices with no AVX512.
