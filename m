From: "cmcaine" <cmcaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Sun, 04 Oct 2020 10:34:22 +0000
Message-ID: <91930.c703235524@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-703235524
X-GitHub-Login: cmcaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you just want Julia and don't mind about binary packages breaking you
can just download Julia from the official site and patchelf it.

On Sun, 4 Oct 2020, 09:32 Tyler Benster, <notifications@github.com> wrote:

> @samuela <https://github.com/samuela> yes, see #98043
> <https://github.com/NixOS/nixpkgs/pull/98043>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-703222043>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABNZA6MPOUOVG3V5VJJOSFDSJAXJRANCNFSM4ONJG3IA>
> .
>
