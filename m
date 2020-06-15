From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wayvnc does not build
Date: Mon, 15 Jun 2020 10:25:56 +0000
Message-ID: <90452.c644043925@nixpkgs.nixlore.dev>
In-Reply-To: <90452@nixpkgs.nixlore.dev>
References: <90452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90452#issuecomment-644043925
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@d4g thanks for the report, I pushed 77bf0246b754af2f730bc99360eaac1b1d43a09b to fix the build.

**Update:** Was about to submit the patch to upstream but that change is already part of https://github.com/any1/wayvnc/commit/26cef852b6923cdc8ca2c8a6f070e522208c8495 so the next release will contain it :)
