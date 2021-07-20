From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thelounge: update publicity config
Date: Tue, 20 Jul 2021 02:37:09 +0000
Message-ID: <124262.c883006088@nixpkgs.nixlore.dev>
In-Reply-To: <124262@nixpkgs.nixlore.dev>
References: <124262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124262#issuecomment-883006088
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option can't simply be "`mkRenamedOptionModule`'d" as the opposite value would be forwarded.
