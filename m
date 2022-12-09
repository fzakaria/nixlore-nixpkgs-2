From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certifi: propgate cacert for its setup-hook
Date: Fri, 09 Dec 2022 12:53:21 +0000
Message-ID: <205295.c1344274651@nixpkgs.nixlore.dev>
In-Reply-To: <205295@nixpkgs.nixlore.dev>
References: <205295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205295#issuecomment-1344274651
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove certifi's `preCheck`, right?  Other than that I think this takes the right approach, though I haven't given it any really deep thought.
