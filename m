From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sequoia: 0.28.0 -> 0.30.1
Date: Tue, 27 Jun 2023 07:37:14 +0000
Message-ID: <237698.c1608959386@nixpkgs.nixlore.dev>
In-Reply-To: <237698@nixpkgs.nixlore.dev>
References: <237698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237698#issuecomment-1608959386
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aish I think the `pname` change has caused the cargoHash to become wrong... (See details at https://github.com/NixOS/nixpkgs/issues/112763 ). A followup PR fixing just that is upcoming.
