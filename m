From: "svmhdvn" <svmhdvn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: patch accounts.conf open permissions error
Date: Wed, 15 Jul 2020 16:06:57 +0000
Message-ID: <93178.c658854194@nixpkgs.nixlore.dev>
In-Reply-To: <93178@nixpkgs.nixlore.dev>
References: <93178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93178#issuecomment-658854194
X-GitHub-Login: svmhdvn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we're not merging this patch upstream, would it be possible to make this even simpler by just turning the error into a warning on stderr?
