From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.77 -> 1.1.91
Date: Wed, 06 Apr 2022 18:13:05 +0000
Message-ID: <165756.c1090580612@nixpkgs.nixlore.dev>
In-Reply-To: <165756@nixpkgs.nixlore.dev>
References: <165756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165756#issuecomment-1090580612
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried changing sound backends, I did all and restarted each time too and nothing. Again it might be because I don't have firmware or something

Odd, im not entirely sure what causes this than. I tried removing `~/.config/Ryujinx` which didn't do much. With the `autoPatchelfHook` addition I still get the same issue.

> As for controllers the settings just shows keyboard 0 and disabled for the current version and 1.1.64

Strange, I'll look into it 👍
