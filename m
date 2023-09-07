From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picard records chromaprint's store path in its INI file but doesn't update that path when chromaprint changes
Date: Thu, 07 Sep 2023 00:36:46 +0000
Message-ID: <96199.c1709299375@nixpkgs.nixlore.dev>
In-Reply-To: <96199@nixpkgs.nixlore.dev>
References: <96199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96199#issuecomment-1709299375
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have chromaprint in `PATH` in the Picard wrapper, so leaving the setting empty indeed works.
