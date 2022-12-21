From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal: add runtime dependencies to LD_LIBRARY_PATH
Date: Wed, 21 Dec 2022 09:12:47 +0000
Message-ID: <207073.c1361048000@nixpkgs.nixlore.dev>
In-Reply-To: <207073@nixpkgs.nixlore.dev>
References: <207073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207073#issuecomment-1361048000
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`autoPatchelfHook` already should use runtimeDependencies
