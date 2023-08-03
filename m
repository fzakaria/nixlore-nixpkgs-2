From: "deefdragon" <deefdragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lens: 6.3.0 -> 6.5.2 and build on Darwin and fix Linux
Date: Thu, 03 Aug 2023 05:13:43 +0000
Message-ID: <242911.c1663301303@nixpkgs.nixlore.dev>
In-Reply-To: <242911@nixpkgs.nixlore.dev>
References: <242911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242911#issuecomment-1663301303
X-GitHub-Login: deefdragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will this solve the extensions issues?
`Could not load extensions: EACCES: permission denied, unlink '/home/<user>/.config/Lens/extensions/cli-lens-extension/cli-lens-extension-0.13.0.tgz'`

Ive had to manually update the permissions to 777 every time I want to actually use lens.
