From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineapple: init at 1174
Date: Mon, 05 Oct 2020 23:06:56 +0000
Message-ID: <99656.c703935760@nixpkgs.nixlore.dev>
In-Reply-To: <99656@nixpkgs.nixlore.dev>
References: <99656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99656#issuecomment-703935760
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  👍 
>
> A shame things didn't work out with #84117 yet. I assume at some point in the future the plan is to build from source, right?

Yes, though for now i hope this is fine. Building from source has proven to be quite a bit of trouble, which i currently do not have the time to get working. I definitely plan to do this in the future.

> This is normal, running official games requires dumping the keys from a Switch so yuzu can decrypt the game files. Homebrew applications may not need this, but I'm not 100% sure about that.

Homebrew applications indeed do not need this. These fuses (or keys) are used to decrypt Nintendo's propietary formats for their games. For legal reasons, they are not provided with the emulator.
