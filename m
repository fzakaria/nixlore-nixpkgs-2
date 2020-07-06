From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkBasalt: init at 0.3.2.2
Date: Mon, 06 Jul 2020 22:32:53 +0000
Message-ID: <92401.c654497329@nixpkgs.nixlore.dev>
In-Reply-To: <92401@nixpkgs.nixlore.dev>
References: <92401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92401#issuecomment-654497329
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, separate packages sound more idiomatic to me. We do not need multilib since Nix supports effortless cross-platform builds.
