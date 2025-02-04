From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-hcloud: init at 1.20.4
Date: Tue, 04 Feb 2025 14:09:36 +0000
Message-ID: <257331.c2634081818@nixpkgs.nixlore.dev>
In-Reply-To: <257331@nixpkgs.nixlore.dev>
References: <257331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257331#issuecomment-2634081818
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, applied code review suggestions. Note that this PR is using pulumi-hcloud **1.20.4** instead of the latest 1.21.2 because newer versions require pulumi ≥ 3.142.0 and we have 3.122.0 in Nixpkgs.
