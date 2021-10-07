From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Thu, 07 Oct 2021 19:20:16 +0000
Message-ID: <110873.c938085284@nixpkgs.nixlore.dev>
In-Reply-To: <110873@nixpkgs.nixlore.dev>
References: <110873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873#issuecomment-938085284
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some experiments with making multiple outputs and by doing that properly, there was no loop in the references anymore. I should look into that some time (this PR isn't high-priority for me, just a nice to have).
