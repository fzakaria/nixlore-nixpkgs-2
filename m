From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] add updateScript to various packages
Date: Sun, 14 May 2023 14:47:12 +0000
Message-ID: <231747.c1546916760@nixpkgs.nixlore.dev>
In-Reply-To: <231747@nixpkgs.nixlore.dev>
References: <231747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231747#issuecomment-1546916760
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated `updateScript` for `tor-browser-bundle-bin` & `mullvad-browser` to use published sha256 hashes and verify their signatures similar to `firefox-bin`'s update script.
