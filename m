From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkShell: make it buildable
Date: Wed, 25 May 2022 00:11:38 +0000
Message-ID: <153194.c1136551174@nixpkgs.nixlore.dev>
In-Reply-To: <153194@nixpkgs.nixlore.dev>
References: <153194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153194#issuecomment-1136551174
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildEnv` is not used anywhere. Shall we delete it?
