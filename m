From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.223 -> 1.1.248
Date: Tue, 23 Aug 2022 14:40:01 +0000
Message-ID: <187942.c1224171825@nixpkgs.nixlore.dev>
In-Reply-To: <187942@nixpkgs.nixlore.dev>
References: <187942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187942#issuecomment-1224171825
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did also want to ask for opinions on symlinking the main executable to `ryujinx` (not capitalised). That's kind of the standard for programs on unix systems, i can definitely see people not being able to find the binary from a `nix-shell` without having to resort to looking in the nix store.
