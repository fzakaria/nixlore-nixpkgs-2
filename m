From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcal: init at 0.9.1
Date: Tue, 01 Aug 2023 16:14:39 +0000
Message-ID: <246058.c1660649509@nixpkgs.nixlore.dev>
In-Reply-To: <246058@nixpkgs.nixlore.dev>
References: <246058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246058#issuecomment-1660649509
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should the package contain the default config.json ? program wont start without a config and withotu default it's tough to come up with one.

` Copy config-sample.json from /usr/share/doc/qcal/ to ~/.config/qcal/config.json and modify accordingly`
