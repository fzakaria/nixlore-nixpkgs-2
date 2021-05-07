From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: Fix darwin build
Date: Fri, 07 May 2021 09:00:01 +0000
Message-ID: <120936.c834190078@nixpkgs.nixlore.dev>
In-Reply-To: <120936@nixpkgs.nixlore.dev>
References: <120936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120936#issuecomment-834190078
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz it might be because I have `sandbox = relaxed`, I'll disable sandboxing and try again

Edit: since `v8` takes a while to build I will run this before I go to bed, in approx 8 hours.
