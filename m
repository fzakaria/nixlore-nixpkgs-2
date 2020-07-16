From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: Fix build flags
Date: Thu, 16 Jul 2020 09:35:01 +0000
Message-ID: <93128.c659296516@nixpkgs.nixlore.dev>
In-Reply-To: <93128@nixpkgs.nixlore.dev>
References: <93128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93128#issuecomment-659296516
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, in that case, If staging-next is empty, and this PR causes a big rebuild, shouldn't we merge it into staging, and then staging into staging-next?
