From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: patch in completion scripts references to environment utilities
Date: Thu, 04 May 2023 12:51:00 +0000
Message-ID: <224474.c1534723279@nixpkgs.nixlore.dev>
In-Reply-To: <224474@nixpkgs.nixlore.dev>
References: <224474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224474#issuecomment-1534723279
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice to have a more robust solution than this dumb search-and-replace... Maybe modify PATH at the top of the scripts?
