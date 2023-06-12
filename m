From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: fix cross compilation
Date: Mon, 12 Jun 2023 10:59:55 +0000
Message-ID: <237330.c1587093303@nixpkgs.nixlore.dev>
In-Reply-To: <237330@nixpkgs.nixlore.dev>
References: <237330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237330#issuecomment-1587093303
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.optionals enableVideo` to match the `buildInputs` dependency?
