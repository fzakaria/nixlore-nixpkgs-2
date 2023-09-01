From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add option to configure systemd service
Date: Fri, 01 Sep 2023 00:30:59 +0000
Message-ID: <252656.c1701947913@nixpkgs.nixlore.dev>
In-Reply-To: <252656@nixpkgs.nixlore.dev>
References: <252656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252656#issuecomment-1701947913
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any precedent for such an Option in nixos?
After all you can still use the regular/manual `systemd.services.borgbackup-job-foo` to set additional setings.
