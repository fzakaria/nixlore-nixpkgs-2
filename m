From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: 0.14.0 -> 0.15.0
Date: Sun, 11 Dec 2022 11:01:55 +0000
Message-ID: <204476.c1345522445@nixpkgs.nixlore.dev>
In-Reply-To: <204476@nixpkgs.nixlore.dev>
References: <204476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204476#issuecomment-1345522445
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed the unnecessary inputs and made the package Linux only for now, as I don't think the new filesystem watcher is compatible with Darwin.
