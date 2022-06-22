From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tkinter/matplotlib: mark tkinter broken if missing, omit from matplotlib
Date: Wed, 22 Jun 2022 09:43:10 +0000
Message-ID: <170565.c1162882851@nixpkgs.nixlore.dev>
In-Reply-To: <170565@nixpkgs.nixlore.dev>
References: <170565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170565#issuecomment-1162882851
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should inherit this meta from the base Python derivation from which the tkinter module is taken.
