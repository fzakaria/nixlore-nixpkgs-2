From: "robwhitaker" <robwhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimageTools.wrapType2 produces bad executable (appimage-exec.sh: No such file or directory)
Date: Fri, 26 May 2023 15:10:35 +0000
Message-ID: <234078.c1564539351@nixpkgs.nixlore.dev>
In-Reply-To: <234078@nixpkgs.nixlore.dev>
References: <234078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234078#issuecomment-1564539351
X-GitHub-Login: robwhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu Yup, that fixed it! I updated my unstable branch on Wednesday (the 24th), so I must have just missed that PR getting into unstable.

Sorry about the extra opened issue. I think I was searching for issues with `appimageTools` instead of `appimage-exec.sh` in the title, so not much came up.

I'll close this now. Thanks!
