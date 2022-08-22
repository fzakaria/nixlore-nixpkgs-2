From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSS patch 'nss-3.15.4-pem-support-20140109.patch.xz' URL is a 404
Date: Mon, 22 Aug 2022 22:51:24 +0000
Message-ID: <187314.c1223286417@nixpkgs.nixlore.dev>
In-Reply-To: <187314@nixpkgs.nixlore.dev>
References: <187314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187314#issuecomment-1223286417
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right -- basically every nixpkg stable build that existed before now cannot be built from source since this thing 404s...
The web archive should be backported?

NSS is such an early dependency for the whole graph of nixpkg this should be fixed I think?
