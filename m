From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Tue, 08 Nov 2022 17:45:25 +0000
Message-ID: <189099.c1307602228@nixpkgs.nixlore.dev>
In-Reply-To: <189099@nixpkgs.nixlore.dev>
References: <189099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099#issuecomment-1307602228
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/modules/i18n/input-method/ibus.nix` (and possibly more?) refer to the option `programs.dconf.packages`, which this PR removes. Migrate them in this PR please?
