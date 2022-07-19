From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werf: 1.2.124 -> 1.2.128
Date: Tue, 19 Jul 2022 12:16:14 +0000
Message-ID: <181711.c1188979442@nixpkgs.nixlore.dev>
In-Reply-To: <181711@nixpkgs.nixlore.dev>
References: <181711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181711#issuecomment-1188979442
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that gitUpdater does not handle vendorSha256, r-ryantm will fail to make PR if it is expected to be updated.
