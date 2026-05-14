From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modules opening firewall ports by default
Date: Thu, 14 May 2026 21:58:33 +0000
Message-ID: <149889.c4455069378@nixpkgs.nixlore.dev>
In-Reply-To: <149889@nixpkgs.nixlore.dev>
References: <149889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149889#issuecomment-4455069378
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stated justification for `openFirewall` not being enabled by default is not trampling on other modules (it's under the "Ensure that the module respect[sic] other modules functionality"). Is there a reason that this issue has been tagged with the `1.severity: security` label when there is no security justification provided for the rule in the first place?
