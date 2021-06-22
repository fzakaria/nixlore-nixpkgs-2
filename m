From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a way to reference NixOS options in CommonMark
Date: Tue, 22 Jun 2021 17:26:36 +0000
Message-ID: <127813.c866184461@nixpkgs.nixlore.dev>
In-Reply-To: <127813@nixpkgs.nixlore.dev>
References: <127813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127813#issuecomment-866184461
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My preference would be to do these links as a post-processing step (either Javascript or an HTML post-processing step). People wouldn't have to remember to add them, and maybe we could even make it smart enough to handle the nested ones.
