From: "dasisdormax" <dasisdormax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astc-encoder: init at 2.5
Date: Mon, 19 Apr 2021 18:22:25 +0000
Message-ID: <119018.c822678255@nixpkgs.nixlore.dev>
In-Reply-To: <119018@nixpkgs.nixlore.dev>
References: <119018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119018#issuecomment-822678255
X-GitHub-Login: dasisdormax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for noticing the build error on Mac. After installing nix and trying the build myself, I got the same problem. 

I'm not sure if this is easy to fix. If not, I'll mark the package as linux-only in the meantime.
