From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.wide-word: unbreak
Date: Tue, 08 Jun 2021 14:54:08 +0000
Message-ID: <126210.c856838960@nixpkgs.nixlore.dev>
In-Reply-To: <126210@nixpkgs.nixlore.dev>
References: <126210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126210#issuecomment-856838960
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, well. That’s kind of bad luck right now because we currently have a whole branch rebuild going on. This wouldn‘t happen if you would do this on master.

It’s not mandatory to regenerate.

But you can wait for https://hydra.nixos.org/build/145016036 to finish and then regenerate.
