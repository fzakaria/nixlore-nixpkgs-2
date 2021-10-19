From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Tue, 19 Oct 2021 21:46:19 +0000
Message-ID: <100057.c947130364@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-947130364
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the only issue remaining is the missing clock on wayland with bash for me. That's probably not a regression though. Would be nice to get a fix as then I may even try wayland for my non-critical stuff. Any idea how to fix that. Home managers bash.enable didn't seem to work.
