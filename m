From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: remove dependency on wireguard-go
Date: Mon, 02 Oct 2023 01:20:30 +0000
Message-ID: <160951.c1742282800@nixpkgs.nixlore.dev>
In-Reply-To: <160951@nixpkgs.nixlore.dev>
References: <160951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160951#issuecomment-1742282800
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, any update on why this was done? Otherwise do I have your blessing to revert it, in #251911 ? wireguard-tools is currently broken on Mac unless you have wireguard-go installed in your PATH.
