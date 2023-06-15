From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.pg: use pkg-config instead of pg_config
Date: Thu, 15 Jun 2023 10:04:48 +0000
Message-ID: <237858.c1592750019@nixpkgs.nixlore.dev>
In-Reply-To: <237858@nixpkgs.nixlore.dev>
References: <237858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237858#issuecomment-1592750019
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 237858` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- discourse
- discourseAllPlugins
- rubyPackages_2_7.pg
- rubyPackages_2_7.sequel_pg

  15 packages built:

- gitlab
- gitlab-ee
- ledger-web
- mastodon
- metasploit
- msfpc
- pgsync
- redmine
- rubyPackages.pg (rubyPackages_3_1.pg)
- rubyPackages.sequel_pg (rubyPackages_3_1.sequel_pg)
- rubyPackages_3_0.pg
- rubyPackages_3_0.sequel_pg
- rubyPackages_3_2.pg
- rubyPackages_3_2.sequel_pg
- social-engineer-toolkit

@tie just checking did you ommit broken/skipped packages ?
