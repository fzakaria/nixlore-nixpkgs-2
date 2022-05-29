From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-5: mark as deprecated
Date: Sun, 29 May 2022 20:48:28 +0000
Message-ID: <175354.c1140521987@nixpkgs.nixlore.dev>
In-Reply-To: <175354@nixpkgs.nixlore.dev>
References: <175354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175354#issuecomment-1140521987
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it looks like ofborg is failing because of the `lib.warn`. Does anyone have a suggestion as to how to do this instead?
