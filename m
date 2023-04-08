From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_19: 1.19.6 -> 1.19.8
Date: Sat, 08 Apr 2023 17:56:21 +0000
Message-ID: <225305.c1500944552@nixpkgs.nixlore.dev>
In-Reply-To: <225305@nixpkgs.nixlore.dev>
References: <225305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225305#issuecomment-1500944552
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant commits that need to be cherry-picked:
- dfccc488dbbc966a37fc589174daa7323da75e26
- 4a65e9f64e53fdca6eed31adba836717a11247d2

With 1001–2500 rebuilds, this should go into staging.
