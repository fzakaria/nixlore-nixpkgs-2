From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nyxt-2.2.3: ERROR **: 00:27:46.959: Unable to configure xdg-desktop-portal access in the WebKit sandbox: GApplication is required.
Date: Sun, 03 Jul 2022 23:37:01 +0000
Message-ID: <158005.c1173196184@nixpkgs.nixlore.dev>
In-Reply-To: <158005@nixpkgs.nixlore.dev>
References: <158005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158005#issuecomment-1173196184
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kenranunderscore the change is not part of the 2.2.4 release, so the patch would need to be picked via fetchpatch.
