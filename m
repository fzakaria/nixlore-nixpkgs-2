From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Sat, 17 Dec 2022 09:43:20 +0000
Message-ID: <172820.c1356147526@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1356147526
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey sorry for the bump but is there a way to add a .bin file without it being compressed, for some reasons when it is a .xz the kernel fail to load it, i tried on arch as well, as .bin it works perfectly but as .bin.xz the kernel complain that it can't find it.
idk why that is but how can i explicity state not to compress when adding it to harware.firmware ? :)
