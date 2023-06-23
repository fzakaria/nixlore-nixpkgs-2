From: "jdagilliland" <jdagilliland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.python-lz4` build failure on x86_64-linux as of `58227ccc`
Date: Fri, 23 Jun 2023 16:06:03 +0000
Message-ID: <219147.c1604495259@nixpkgs.nixlore.dev>
In-Reply-To: <219147@nixpkgs.nixlore.dev>
References: <219147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219147#issuecomment-1604495259
X-GitHub-Login: jdagilliland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I closed all my browser tabs (I am a chronic leaver open of too many
tabs) and the build works just fine now. Thanks for taking a look!

On Thu, Jun 22, 2023, 23:37 kirillrdy ***@***.***> wrote:

> @jdagilliland <https://github.com/jdagilliland> looks like process is
> being killed
>
> how much RAM do you have ? also check dmesg or journalctl to check if its
> OOM killer
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/219147#issuecomment-1603638588>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAKRYEE5N52V5YJQMIZOTUTXMUFOJANCNFSM6AAAAAAVNG7VFU>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
