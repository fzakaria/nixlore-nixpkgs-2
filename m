From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig 2.13 without recent patches makes parts of Emacs unusable
Date: Sat, 14 Nov 2020 08:36:57 +0000
Message-ID: <101813.c727168459@nixpkgs.nixlore.dev>
In-Reply-To: <101813@nixpkgs.nixlore.dev>
References: <101813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101813#issuecomment-727168459
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, we would also try reproducing it on another Linux distro with recent enough fontconfig (Arch/Manjaro VM) and possibly reporting it [upstream](https://gitlab.freedesktop.org/fontconfig/fontconfig). Though I guess removing the font for now is probably fine as the font has limited usefulness.
