From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poweralertd: init at 0.1.0
Date: Sun, 04 Apr 2021 16:34:04 +0000
Message-ID: <105165.c813061705@nixpkgs.nixlore.dev>
In-Reply-To: <105165@nixpkgs.nixlore.dev>
References: <105165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105165#issuecomment-813061705
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `poweralertd.override { systemd = elogind; }` builds as well.
