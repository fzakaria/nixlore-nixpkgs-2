From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-utils: install man pages
Date: Tue, 11 Aug 2020 18:53:04 +0000
Message-ID: <95203.r465341307@nixpkgs.nixlore.dev>
In-Reply-To: <95203@nixpkgs.nixlore.dev>
References: <95203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95203#pullrequestreview-465341307
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe we have a setup hook that provides `installManPage`. Could you switch to using this?
