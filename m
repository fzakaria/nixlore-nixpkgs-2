From: "framp" <framp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl530Packages.PerconaToolkit doesn't exec (Exec format error)
Date: Thu, 25 Jun 2020 14:30:26 +0000
Message-ID: <91419.c649584766@nixpkgs.nixlore.dev>
In-Reply-To: <91419@nixpkgs.nixlore.dev>
References: <91419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91419#issuecomment-649584766
X-GitHub-Login: framp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That did the trick, thanks!
I have a PR which should work, I'll test it asap and send it
https://github.com/framp/nixpkgs/commit/d7c88aec98de2b6cb01bd5de2190ce7538fbba77
