From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: rename several settings
Date: Sun, 22 Jan 2023 12:31:13 +0000
Message-ID: <211991.c1399472942@nixpkgs.nixlore.dev>
In-Reply-To: <211991@nixpkgs.nixlore.dev>
References: <211991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211991#issuecomment-1399472942
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying over my comment from https://github.com/NixOS/nixpkgs/pull/193757 for visibility.

Perhaps something like what was done with the git module ( https://github.com/NixOS/nixpkgs/pull/207063 ) could be done here. This would allow arbitrary ordering of options (for Include and what not)
