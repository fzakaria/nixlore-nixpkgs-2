From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bkcrack: init at 1.5.0
Date: Sun, 13 Nov 2022 14:08:38 +0000
Message-ID: <200762.c1312740140@nixpkgs.nixlore.dev>
In-Reply-To: <200762@nixpkgs.nixlore.dev>
References: <200762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200762#issuecomment-1312740140
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does upstream specifically set the date to 1980? or is this a build issue?

Date is fixed to 1980-01-01 for reproducibility during build. Should I patch the code to remove the build date from the version string?
