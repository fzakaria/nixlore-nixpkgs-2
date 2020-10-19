From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netatalk pulls in X11, even with environment.noXlibs
Date: Mon, 19 Oct 2020 00:30:06 +0000
Message-ID: <100997.c711449227@nixpkgs.nixlore.dev>
In-Reply-To: <100997@nixpkgs.nixlore.dev>
References: <100997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100997#issuecomment-711449227
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, thanks!

On Mon, Oct 19, 2020, 3:25 AM Jan Tojnar <notifications@github.com> wrote:

> Xlibs do not seem to be needed for pycairo itself, opened #101022
> <https://github.com/NixOS/nixpkgs/pull/101022>. Of course, cairo still
> needs x11.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/100997#issuecomment-711402472>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGRJXCJUHICCYUVMNFNUWTSLM6LFANCNFSM4SVFPQKA>
> .
>
