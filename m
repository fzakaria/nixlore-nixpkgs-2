From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: 26.10.7 -> 26.10.8
Date: Mon, 14 Dec 2026 02:52:39 +0000
Message-ID: <601976.c7685976809@nixpkgs.nixlore.dev>
In-Reply-To: <601976@nixpkgs.nixlore.dev>
References: <601976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601976#issuecomment-7685976809
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot regress this. I think it's related with CI runner? 
Gradle end with `Could not connect to the Gradle daemon.`, but daemon runs on 127.0.0.1:49195
