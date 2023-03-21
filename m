From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rigsofrods-bin: init at 2022.12
Date: Tue, 21 Mar 2023 09:42:08 +0000
Message-ID: <222210.c1477530643@nixpkgs.nixlore.dev>
In-Reply-To: <222210@nixpkgs.nixlore.dev>
References: <222210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222210#issuecomment-1477530643
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added `alsa-lib` to `runtimeDependencies`, so that we don't need the workaround above.
