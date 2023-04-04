From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.distlib: remove unnecessary and unreproducible exe's
Date: Tue, 04 Apr 2023 16:05:11 +0000
Message-ID: <224670.c1496237372@nixpkgs.nixlore.dev>
In-Reply-To: <224670@nixpkgs.nixlore.dev>
References: <224670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224670#issuecomment-1496237372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are we going to have more occasions like this and that https://github.com/NixOS/nixpkgs/commit/0cf7fb8f055d27f599b7e6d597009bf1cece5983 ? If so I would suggest a hook that also checks if the files are binary wise exe's.
