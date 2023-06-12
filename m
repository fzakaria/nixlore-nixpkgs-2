From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moonraker and optional runtime dependencies
Date: Mon, 12 Jun 2023 18:08:11 +0000
Message-ID: <236834.c1587828745@nixpkgs.nixlore.dev>
In-Reply-To: <236834@nixpkgs.nixlore.dev>
References: <236834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236834#issuecomment-1587828745
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MarSoft please check PR above. Be sure to override with `{ useGpiod = true; }`
