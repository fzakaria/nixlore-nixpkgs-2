From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] grocy: 2.7.1 -> 3.0.1 (CVE-2020-15253)
Date: Wed, 17 Mar 2021 19:16:00 +0000
Message-ID: <108500.c801343932@nixpkgs.nixlore.dev>
In-Reply-To: <108500@nixpkgs.nixlore.dev>
References: <108500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108500#issuecomment-801343932
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One major consumer of the REST API is the Android app which just broke for me. 

Would it be possible to keep both versions and set `knownVulnerabilities` on the old one?
