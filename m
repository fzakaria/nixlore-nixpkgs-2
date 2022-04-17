From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noto-fonts: switch to variable fonts
Date: Sun, 17 Apr 2022 06:15:27 +0000
Message-ID: <166953.c1100812824@nixpkgs.nixlore.dev>
In-Reply-To: <166953@nixpkgs.nixlore.dev>
References: <166953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166953#issuecomment-1100812824
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, the status now is to wait a few days to see if Google fixes https://github.com/googlefonts/noto-fonts/issues/2315, https://github.com/googlefonts/noto-fonts/issues/2316, https://github.com/googlefonts/noto-fonts/issues/2317, and https://github.com/googlefonts/noto-fonts/issues/2326, as fixing those will simplify the packaging. Worst case I'll have to special-case exclude the buggy fonts.
