From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pyside2: fails to build on nixos-unstable
Date: Wed, 08 Jul 2020 22:57:05 +0000
Message-ID: <91726.c655799704@nixpkgs.nixlore.dev>
In-Reply-To: <91726@nixpkgs.nixlore.dev>
References: <91726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91726#issuecomment-655799704
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like updating pyside2 to 5.12.6 fixed this issue on my fork: https://github.com/ashkitten/nixpkgs/commit/9ad580585cea1e706fc2b7cb0e0d775b5982bca5
