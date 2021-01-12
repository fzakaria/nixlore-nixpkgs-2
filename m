From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC fixing build-mix
Date: Tue, 12 Jan 2021 12:50:06 +0000
Message-ID: <105002.c758634754@nixpkgs.nixlore.dev>
In-Reply-To: <105002@nixpkgs.nixlore.dev>
References: <105002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105002#issuecomment-758634754
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hauleth just found one issue with the buildMix. I was personally getting trying to change the current version.
Here is the issue for reference
https://github.com/elixir-lang/elixir/issues/10517
It will be fixed in elixir 1.12.
Not sure yet how to proceed in the meanwhile.
After the fetch-mix PR is merged, It should be given more considerations.
