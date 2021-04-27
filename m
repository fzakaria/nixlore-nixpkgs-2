From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tables: fix usage, add tests
Date: Tue, 27 Apr 2021 09:01:02 +0000
Message-ID: <119258.c827443272@nixpkgs.nixlore.dev>
In-Reply-To: <119258@nixpkgs.nixlore.dev>
References: <119258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119258#issuecomment-827443272
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libminc also uses 1.10 https://github.com/NixOS/nixpkgs/pull/119572. More packages may show up.
Check with @bcdarwin for libminc if reverting version is OK. If it works for libminc then I'd say go ahead.
