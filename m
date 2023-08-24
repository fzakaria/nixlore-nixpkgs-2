From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.musescore-downloader: use buildNpmPackage
Date: Thu, 24 Aug 2023 00:41:03 +0000
Message-ID: <250250.r1592588853@nixpkgs.nixlore.dev>
In-Reply-To: <250250@nixpkgs.nixlore.dev>
References: <250250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250250#pullrequestreview-1592588853
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This approach seems sound, thank you for doing this!

If you have the spare bandwidth, it might be good to include a bit of message in your upstream PR briefly explaining why this matters and asking to ensure they don't truly need an unreleased pdfkit for some weird reason

Either way, this looks like the correct approach and I appreciate you handling this :)

(Also I'll wait a bit longer on @ners or @legendofmiracles before merging this, since it would be nice for it to have a maintainer in the list before merging)
