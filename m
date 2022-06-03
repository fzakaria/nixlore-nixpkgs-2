From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: mark dotnet unbroken on Darwin
Date: Fri, 03 Jun 2022 05:54:49 +0000
Message-ID: <176000.r994468101@nixpkgs.nixlore.dev>
In-Reply-To: <176000@nixpkgs.nixlore.dev>
References: <176000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176000#pullrequestreview-994468101
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- https://hydra.nixos.org/build/178192841
- https://hydra.nixos.org/build/178203550
- https://hydra.nixos.org/build/178270816

Those were the reason that this (overly broad) broken mark was added.

According to ofborg they build properly again, so guess this is ok.

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
