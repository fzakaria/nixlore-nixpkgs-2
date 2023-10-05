From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veyon: init at 4.9.6.1
Date: Thu, 05 Oct 2023 22:57:35 +0000
Message-ID: <259236.c1749767442@nixpkgs.nixlore.dev>
In-Reply-To: <259236@nixpkgs.nixlore.dev>
References: <259236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259236#issuecomment-1749767442
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the service working, turns out you have to specify `wantedBy` from Nix also.
