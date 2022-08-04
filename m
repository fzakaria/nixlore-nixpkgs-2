From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nerd-dictation: init at unstable-2022-07-12
Date: Thu, 04 Aug 2022 18:36:47 +0000
Message-ID: <185148.c1205628493@nixpkgs.nixlore.dev>
In-Reply-To: <185148@nixpkgs.nixlore.dev>
References: <185148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185148#issuecomment-1205628493
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently broken at runtime:

> OSError: cannot load library '/nix/store/wc8vqabnp5rzdb93hqgjmcj057sbk7xf-vosk-api/lib/libvosk.so': /nix/store/wc8vqabnp5rzdb93hqgjmcj057sbk7xf-vosk-api/lib/libvosk.so: undefined symbol: _ZTVN3fst11SymbolTableE
