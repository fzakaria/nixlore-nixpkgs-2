From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Characters from Zapf Dingbats in PDF are not rendered (poppler/fontconfig)
Date: Thu, 08 Jul 2021 16:09:23 +0000
Message-ID: <90705.c876565370@nixpkgs.nixlore.dev>
In-Reply-To: <90705@nixpkgs.nixlore.dev>
References: <90705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90705#issuecomment-876565370
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think aliasing to DejaVu is the way to go, the difference in rendering is minimal so there's no reason to add extra fonts. @jtojnar, do you have any thoughts on the right solution?
