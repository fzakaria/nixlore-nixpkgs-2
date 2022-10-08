From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: fixup, remove skia from store
Date: Sat, 08 Oct 2022 20:06:33 +0000
Message-ID: <194982.c1272389403@nixpkgs.nixlore.dev>
In-Reply-To: <194982@nixpkgs.nixlore.dev>
References: <194982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194982#issuecomment-1272389403
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d thanks for you reply, you solution is obviously better, and I will look up more about `removeReferencesTo`

Could you elaborate on how did you find that skia was holding references to source path ? I have had similar issues with some of my derivations, would be handly to understand better how it works,

Thanks in advance,
