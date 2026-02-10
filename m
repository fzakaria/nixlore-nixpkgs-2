From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coq_nvim and chadtree neovim plugins are packaged improperly
Date: Tue, 10 Feb 2026 13:52:25 +0000
Message-ID: <196279.c3877759950@nixpkgs.nixlore.dev>
In-Reply-To: <196279@nixpkgs.nixlore.dev>
References: <196279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196279#issuecomment-3877759950
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's now possible to add a default lua config for vim plugins `passthru.initLua` (look at overrides.nix). Is this issue still valid ?
