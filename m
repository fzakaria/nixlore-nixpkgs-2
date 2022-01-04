From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] many python3Packages unbreak build on python 3.10
Date: Tue, 04 Jan 2022 22:22:00 +0000
Message-ID: <153432.c1005214585@nixpkgs.nixlore.dev>
In-Reply-To: <153432@nixpkgs.nixlore.dev>
References: <153432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153432#issuecomment-1005214585
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @adisbladis what should be done?

I don't know. I'm not maintaining `pythonXPackages.poetry`, only the top-level `poetry` derivation.
I actively try to have as little as possible to do with maintenance of anything Python in nixpkgs.
