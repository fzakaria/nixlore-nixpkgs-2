From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mynewt-newt: 1.7.0 -> 1.10.0
Date: Thu, 30 Jun 2022 13:04:58 +0000
Message-ID: <178664.c1171194915@nixpkgs.nixlore.dev>
In-Reply-To: <178664@nixpkgs.nixlore.dev>
References: <178664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178664#issuecomment-1171194915
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 I removed the `fetchpatch` import. 

I am not used to Hydra, where exactly did you spot a regression? Hydra still only builds the 1.7.0 version if I see that correctly?
