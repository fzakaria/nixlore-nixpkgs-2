From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip missing modules.
Date: Tue, 15 Feb 2022 07:35:46 +0000
Message-ID: <114051.c1039946929@nixpkgs.nixlore.dev>
In-Reply-To: <114051@nixpkgs.nixlore.dev>
References: <114051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114051#issuecomment-1039946929
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar https://github.com/NixOS/nixpkgs/pull/160107 has been solved, so this should be unblocked.

I also agree `pyqt5_sip` should be exposed from python-packages.nix. Probably best to move it into a `pyqt/sip.nix`?
