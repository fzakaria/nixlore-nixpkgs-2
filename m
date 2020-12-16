From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextdns: add package override option
Date: Wed, 16 Dec 2020 21:44:40 +0000
Message-ID: <107005.c747059671@nixpkgs.nixlore.dev>
In-Reply-To: <107005@nixpkgs.nixlore.dev>
References: <107005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107005#issuecomment-747059671
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pnelson adding a `package` option is fine. I just try to point out that overlays achieve the same thing. In **my** opinion the `package` option adds more value when there are multiple variants or versions.
