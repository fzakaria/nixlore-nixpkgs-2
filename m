From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Fri, 06 May 2022 18:48:03 +0000
Message-ID: <103746.c1119919466@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-1119919466
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes if i recall correctly, it's a race condition somewhere.
On my slower computer, never any problem, but on the fast one, always. And
they share the exact same NixOS conf

On Fri, May 6, 2022, 20:14 vvs- ***@***.***> wrote:

> Another problem with this bug is that it's not 100% reproducible. It used
> to crash here on 21.11. But then it suddenly stopped crashing with no
> apparent reason (no updates to Gnome) and I didn't see it ever since.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-1119868825>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AANK7SFRHZVGFUQRV227S4DVIVORDANCNFSM4TVDLN7Q>
> .
> You are receiving this because you are subscribed to this thread.Message
> ID: ***@***.***>
>
