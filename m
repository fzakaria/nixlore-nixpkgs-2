From: "Ferdi265" <Ferdi265@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-mirror: 0.8.1 -> 0.9.2
Date: Wed, 30 Mar 2022 20:29:55 +0000
Message-ID: <166458.c1083594626@nixpkgs.nixlore.dev>
In-Reply-To: <166458@nixpkgs.nixlore.dev>
References: <166458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166458#issuecomment-1083594626
X-GitHub-Login: Ferdi265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that failing backport is expected, same happened on the 0.5.0 -> 0.8.1 update.
NixOS stable is missing pipectl for that to work.
