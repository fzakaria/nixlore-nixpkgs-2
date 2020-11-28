From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.LaTeXML: patch shebangs to use full path to perl on darwin
Date: Sat, 28 Nov 2020 21:05:50 +0000
Message-ID: <105271.r540417713@nixpkgs.nixlore.dev>
In-Reply-To: <105271@nixpkgs.nixlore.dev>
References: <105271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105271#pullrequestreview-540417713
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 105271` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- perl530Packages.LaTeXML
- perl532Packages.LaTeXML

Result of `nixpkgs-review pr 105271` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- perl530Packages.LaTeXML
- perl532Packages.LaTeXML

Tested `bin/latexml*` OK on darwin x64

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
