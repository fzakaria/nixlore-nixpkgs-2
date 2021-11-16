From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.61 -> 5.62
Date: Tue, 16 Nov 2021 10:43:10 +0000
Message-ID: <145920.c970144290@nixpkgs.nixlore.dev>
In-Reply-To: <145920@nixpkgs.nixlore.dev>
References: <145920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145920#issuecomment-970144290
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would need to be backported to stable, but the patch for [CVE-2021-43400](https://cve.circl.lu/cve/CVE-2021-43400) doesn't apply to bluez 5.58.
