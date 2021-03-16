From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseat: init at 0.5.0
Date: Tue, 16 Mar 2021 18:31:21 +0000
Message-ID: <116545.c800507244@nixpkgs.nixlore.dev>
In-Reply-To: <116545@nixpkgs.nixlore.dev>
References: <116545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116545#issuecomment-800507244
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed `scdoc` since there is only a man page for the `seatd` server, which we don't build and use here.
