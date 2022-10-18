From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: Update back to 11.3 on Darwin
Date: Tue, 18 Oct 2022 22:09:44 +0000
Message-ID: <196565.c1283064499@nixpkgs.nixlore.dev>
In-Reply-To: <196565@nixpkgs.nixlore.dev>
References: <196565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196565#issuecomment-1283064499
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I'm personally convinced that this PR would fall under that 22.11 freeze.  The `gcc` condition probably doesn't really apply on Darwin, and minor update shouldn't be a "breaking change".
