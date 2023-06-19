From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuic: init at 1.0.0
Date: Mon, 19 Jun 2023 13:15:42 +0000
Message-ID: <238489.c1597175480@nixpkgs.nixlore.dev>
In-Reply-To: <238489@nixpkgs.nixlore.dev>
References: <238489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238489#issuecomment-1597175480
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is failing due to Cargo.lock missing, please use importCargoLock.
