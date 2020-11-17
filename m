From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-tools-lunarg: init at 1.2.141.0
Date: Tue, 17 Nov 2020 07:00:17 +0000
Message-ID: <103957.c728730371@nixpkgs.nixlore.dev>
In-Reply-To: <103957@nixpkgs.nixlore.dev>
References: <103957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103957#issuecomment-728730371
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith, Would it be possible for you to write a comment explaining the `dontPatchElf` and `libPath` lines? I just copied them from the other layer derivation. It kind of makes sense given the dynamic loading these things do but it would be nice to have that written down somewhere.
