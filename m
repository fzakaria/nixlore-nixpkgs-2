From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaultwarden: Insecure permissions of files in state directory
Date: Mon, 29 Aug 2022 06:05:59 +0000
Message-ID: <179415.c1229817496@nixpkgs.nixlore.dev>
In-Reply-To: <179415@nixpkgs.nixlore.dev>
References: <179415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179415#issuecomment-1229817496
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose this is a security issue. We probably want to prevent someone from getting a database dump as much as possible.
