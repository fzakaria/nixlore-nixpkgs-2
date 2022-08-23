From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.freon fails to build successfully
Date: Tue, 23 Aug 2022 19:33:03 +0000
Message-ID: <188077.c1224709188@nixpkgs.nixlore.dev>
In-Reply-To: <188077@nixpkgs.nixlore.dev>
References: <188077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188077#issuecomment-1224709188
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build log does not contain the relevant information about why exactly the build fails. Regardless, extensions are hardly maintained on the stable channel. Feel free to investigate and provide a fix, but I suggest you to overlay the current unstable extensions into your system.
