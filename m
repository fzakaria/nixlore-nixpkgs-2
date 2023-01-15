From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi: kodi-send doesn't find python module 'kodi'
Date: Sun, 15 Jan 2023 01:54:41 +0000
Message-ID: <209190.c1383021883@nixpkgs.nixlore.dev>
In-Reply-To: <209190@nixpkgs.nixlore.dev>
References: <209190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209190#issuecomment-1383021883
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. Sorry for the delay on this. Can you please give https://github.com/NixOS/nixpkgs/pull/210802 a quick test to confirm everything is working as expected? I was able to run the program with `--help` and it looked fine, and the source code is pretty simple so I feel like we're good here... but I would appreciate you actually running and confirming your case is fixed.
