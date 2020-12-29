From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: 0.10.0 -> 0.11.0
Date: Tue, 29 Dec 2020 06:50:18 +0000
Message-ID: <107557.c751969761@nixpkgs.nixlore.dev>
In-Reply-To: <107557@nixpkgs.nixlore.dev>
References: <107557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107557#issuecomment-751969761
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien Thanks for the update
Here is a link to the [rust part of the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#rust)

I've just checked the section, and they suggest using cargo.lock patch. However in this case I'm not even sure what to patch, as the cargo.lock is potentially correct, just referring to two different crates with the same name.
If anybody has an idea of what to patch, I'm open to trying it.
