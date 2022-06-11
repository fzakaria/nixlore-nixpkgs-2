From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: 3.68.4 -> 3.79
Date: Sat, 11 Jun 2022 09:56:35 +0000
Message-ID: <176794.c1152891850@nixpkgs.nixlore.dev>
In-Reply-To: <176794@nixpkgs.nixlore.dev>
References: <176794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176794#issuecomment-1152891850
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.68.4 being "the last release of the 3.68 ESR series" doesn't imply an issue in my eyes.  Migrating the default now sounds OK to me, but in that case we still keep the old one for stuff based on FF 91?  (I'm not aware of a way to make them work with the new nss.)
