From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa: spin libgbm into a separate output
Date: Fri, 11 Aug 2023 06:37:41 +0000
Message-ID: <219534.c1674273000@nixpkgs.nixlore.dev>
In-Reply-To: <219534@nixpkgs.nixlore.dev>
References: <219534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219534#issuecomment-1674273000
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will need some rethinking given that upstream doesn't guarantee any sort of compatibility between mesa versions w.r.t. libgbm.
