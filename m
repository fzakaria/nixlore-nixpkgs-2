From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libresolv: fix build on aarch64-darwin
Date: Fri, 26 Nov 2021 21:50:27 +0000
Message-ID: <147453.c980447027@nixpkgs.nixlore.dev>
In-Reply-To: <147453@nixpkgs.nixlore.dev>
References: <147453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147453#issuecomment-980447027
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode That makes sense. It should be fine to put this on staging then. It would be nice to change the aarch64-darwin stdenv to use this fixed source build now.
