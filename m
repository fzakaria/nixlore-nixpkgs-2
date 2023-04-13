From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Thu, 13 Apr 2023 20:15:27 +0000
Message-ID: <224927.c1507559510@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1507559510
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had the same issue. Is there anyway to build incrementally or garbage collect along the way? Seems like we could submit a request to the nixpkgs-review maintainer, as this seems like a common issue

Not AFAIK but indeed it would be nice! however the key is not to lose those precious log files in GC...
