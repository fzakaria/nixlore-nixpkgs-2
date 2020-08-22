From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update ROCm to 3.7.0
Date: Sat, 22 Aug 2020 06:22:26 +0000
Message-ID: <95489.c678602365@nixpkgs.nixlore.dev>
In-Reply-To: <95489@nixpkgs.nixlore.dev>
References: <95489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95489#issuecomment-678602365
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with you making that call. I have a build failure with `rocminfo` which blocks CI for the overlay, so I've not run anything on 3.7 yet. But I think two of you have now run it, though with some differing results, so perhaps that's enough.
