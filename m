From: "MarkGhanz" <MarkGhanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use 32-bit wine and launch some emulator games after an update
Date: Mon, 26 Jun 2023 19:04:41 +0000
Message-ID: <239515.c1608072938@nixpkgs.nixlore.dev>
In-Reply-To: <239515@nixpkgs.nixlore.dev>
References: <239515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239515#issuecomment-1608072938
X-GitHub-Login: MarkGhanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well...After removing `programs.steam` configuration everything starts to work again. I really wonder what happens in the steam configuration to prevent wine from working after a kernel update.
