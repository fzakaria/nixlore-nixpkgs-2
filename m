From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add one line xkb config to add hyper to the keymap
Date: Mon, 19 Jul 2021 08:19:50 +0000
Message-ID: <130594.c882347681@nixpkgs.nixlore.dev>
In-Reply-To: <130594@nixpkgs.nixlore.dev>
References: <130594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130594#issuecomment-882347681
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you add a `console.useXkbConfig = true;` it should also work in a Linux vt.
