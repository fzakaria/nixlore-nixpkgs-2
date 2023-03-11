From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hase: init at unstable-2020-10-06
Date: Sat, 11 Mar 2023 20:44:31 +0000
Message-ID: <220664.c1465013093@nixpkgs.nixlore.dev>
In-Reply-To: <220664@nixpkgs.nixlore.dev>
References: <220664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220664#issuecomment-1465013093
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres feedback applied, except for changing `propagatedBuildInputs` to `buildInputs` as that breaks the Hase build.
