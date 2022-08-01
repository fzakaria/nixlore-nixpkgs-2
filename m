From: "ooesili" <ooesili@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add curl as dependency to wasm-pack on all systems
Date: Mon, 01 Aug 2022 15:06:01 +0000
Message-ID: <181907.c1201326007@nixpkgs.nixlore.dev>
In-Reply-To: <181907@nixpkgs.nixlore.dev>
References: <181907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181907#issuecomment-1201326007
X-GitHub-Login: ooesili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 Unfortunately no, I was poking around in the code of wasm-pack looking for a way to do that but there are no guards around that function.
