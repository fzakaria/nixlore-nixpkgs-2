From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: Factor out version specific attrs
Date: Sat, 20 Feb 2021 18:34:01 +0000
Message-ID: <113796.c782729530@nixpkgs.nixlore.dev>
In-Reply-To: <113796@nixpkgs.nixlore.dev>
References: <113796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113796#issuecomment-782729530
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, hadn't seen that (or-tools is the reason I wanted to upgrade abseil-cpp too). So I guess it turns out that for now only the most recent version of abseil-cpp is needed for the packages in nixpkgs, but it's still worth providing multiple versions to make future upgrades easier?
