From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 22.1.4 -> 22.1.5
Date: Tue, 09 Aug 2022 17:09:44 +0000
Message-ID: <185699.c1209645949@nixpkgs.nixlore.dev>
In-Reply-To: <185699@nixpkgs.nixlore.dev>
References: <185699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185699#issuecomment-1209645949
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat what do you recommend me to deal with this? Keep the darwin patch (which builds, but I can't test), or revert and just push the bump?

PS: Meanwhile, the "No channel PR" [won't re-trigger in the right target](https://github.com/NixOS/nixpkgs/blob/2f69e982ace00128c0641c368aee171cb56fb13e/.github/workflows/no-channel.yml#L3).
