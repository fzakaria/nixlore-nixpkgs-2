From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Tue, 14 Jun 2022 15:32:55 +0000
Message-ID: <174634.c1155360203@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#issuecomment-1155360203
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* **qremotecontrol-server**: ow. I still occasionally use that... I guess I should switch to kde-connect,  though I prefer qremotecontrol because it does _one thing well_
* **miniaudicle**: they have a ticket about that https://github.com/ccrma/miniAudicle/issues/40 but there hasn't been any activity in the last year. Fortunately, there is a pending pr and it looks like the changes are quite simple so we could just apply that https://github.com/ccrma/miniAudicle/pull/44
