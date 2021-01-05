From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: support multiple `cargo` invocations
Date: Tue, 05 Jan 2021 12:42:58 +0000
Message-ID: <105825.c754612215@nixpkgs.nixlore.dev>
In-Reply-To: <105825@nixpkgs.nixlore.dev>
References: <105825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105825#issuecomment-754612215
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien 

> I must acknowledge that I don't really like this API. Possible suggestions:
> (...)
> What do you think?

Well, I think we're unfortunately entering bike-shedding territory here. I prefer a Nix level solution or else I wouldn't have written it this way :wink: However, if you commit to approving the solution you outlined I'll implement it so we can get the functionality merged.
