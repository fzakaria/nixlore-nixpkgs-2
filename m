From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.protobuf: init at 0.4.0
Date: Tue, 02 Aug 2022 11:54:29 +0000
Message-ID: <184637.c1202386934@nixpkgs.nixlore.dev>
In-Reply-To: <184637@nixpkgs.nixlore.dev>
References: <184637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184637#issuecomment-1202386934
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the update script accept parameters to only generate expressions for new packages?

Unlike the vim updater, I dont think it's that smart yet. The way you did is my preferred one. I am bit surprised you didn't need any other dependencies ? other than that ok. Are there some tests you could run ?
