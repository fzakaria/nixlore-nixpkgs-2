From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Option definition" is confusing
Date: Wed, 01 Nov 2023 22:02:46 +0000
Message-ID: <185234.c1789752786@nixpkgs.nixlore.dev>
In-Reply-To: <185234@nixpkgs.nixlore.dev>
References: <185234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185234#issuecomment-1789752786
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just some brief notes:
- Let's not bother introducing terms for things we didn't have or need a term before. E.g. we don't have one for "config value wrapper", and I don't think I ever needed it
- We should definitely have terms for the things we needed terms for before. Notably missing from the proposal here is "option declaration"
- We should be able to look at a NixOS module and comment the name each of the individuals parts. I'd like to see a proposal formulated in that way, which should make it much more understandable.
