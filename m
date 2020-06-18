From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: crashes when trying to open a file selection dialog
Date: Thu, 18 Jun 2020 10:38:28 +0000
Message-ID: <90645.c645935039@nixpkgs.nixlore.dev>
In-Reply-To: <90645@nixpkgs.nixlore.dev>
References: <90645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90645#issuecomment-645935039
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current best practice is using `wrapGAppsHook` see https://nixos.org/nixpkgs/manual/#ssec-gnome-common-issues
