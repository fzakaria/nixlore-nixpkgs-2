From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: 3.0.5 -> 3.0.7
Date: Wed, 02 Nov 2022 08:59:31 +0000
Message-ID: <198999.c1299884385@nixpkgs.nixlore.dev>
In-Reply-To: <198999@nixpkgs.nixlore.dev>
References: <198999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198999#issuecomment-1299884385
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch situation was worse than I anticipated.  It broke build on `*-darwin`.  Resolved for now by 70ca403dc22
