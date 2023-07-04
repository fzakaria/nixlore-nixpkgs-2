From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: remove package and module on upstream maintainer request
Date: Tue, 04 Jul 2023 18:58:16 +0000
Message-ID: <241462.c1620626238@nixpkgs.nixlore.dev>
In-Reply-To: <241462@nixpkgs.nixlore.dev>
References: <241462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241462#issuecomment-1620626238
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please switch to a different software like `inadyn` or `knsupdate`.

Neither seem to have NixOS modules. Can we wait with removing `services.ddclient` until there's an easy migration path (NixOS module) please?
