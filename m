From: "pecigonzalo" <pecigonzalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken tree-sitter-hcl/terraform grammar
Date: Thu, 26 Jan 2023 08:53:40 +0000
Message-ID: <211108.c1404706991@nixpkgs.nixlore.dev>
In-Reply-To: <211108@nixpkgs.nixlore.dev>
References: <211108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211108#issuecomment-1404706991
X-GitHub-Login: pecigonzalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sharing @jay-aye-see-kay! I might have misunderstood but they are separate issues, right?

- Creating an overlay adding the `terraform` grammar
- Using `withAllGrammars` to fix

Does `withAllGrammars` add the Terraform grammar somehow without adding the overlay?
