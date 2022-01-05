From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3{8,9}Packages.scikit-learn: 1.0.1 -> 1.0.2
Date: Wed, 05 Jan 2022 12:40:29 +0000
Message-ID: <153524.c1005652457@nixpkgs.nixlore.dev>
In-Reply-To: <153524@nixpkgs.nixlore.dev>
References: <153524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153524#issuecomment-1005652457
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR should indeed not be backported as we don't do package version updated on stable generally and a fix for 0.24 is already in 21.11.
