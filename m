From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Wed, 02 Nov 2022 18:48:28 +0000
Message-ID: <188086.c1301073411@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1301073411
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, assuming it's for local use, is there harm in just storing a static private key and using it for all builds -- does that introduce an potential attack vector, or no because you'd have to modify the store path?
