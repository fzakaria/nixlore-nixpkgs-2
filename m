From: "juliosueiras" <juliosueiras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Tue, 03 May 2022 14:20:19 +0000
Message-ID: <124963.c1116157179@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-1116157179
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dyaso fyi, the purpose of the wrapper is for tweaking and figuring out which packages is needed it for runtime, since for example, there are a few files path that need to be copied instead of symlink for Unreal to work(for building a game)
