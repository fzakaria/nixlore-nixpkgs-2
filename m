From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: License of package versus license of source/project and propagation of licenses
Date: Fri, 11 Sep 2026 16:04:39 +0000
Message-ID: <106471.c5637213272@nixpkgs.nixlore.dev>
In-Reply-To: <106471@nixpkgs.nixlore.dev>
References: <106471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106471#issuecomment-5637213272
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting to think we should also add `meta.license` to src derivations and make it so that we have the license be about what is contained in the derivation output.
