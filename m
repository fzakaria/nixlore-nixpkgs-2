From: "brokenpylons" <brokenpylons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Mon, 31 Jul 2023 23:34:53 +0000
Message-ID: <243448.c1659348877@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1659348877
X-GitHub-Login: brokenpylons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe setting the FLUTTER_ROOT environment variable to the joined derivation would work.
