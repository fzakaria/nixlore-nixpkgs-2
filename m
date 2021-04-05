From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracy: force-disable LTO for darwin
Date: Mon, 05 Apr 2021 17:12:04 +0000
Message-ID: <118611.c813511295@nixpkgs.nixlore.dev>
In-Reply-To: <118611@nixpkgs.nixlore.dev>
References: <118611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118611#issuecomment-813511295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please change fixupPhase to postFixup.
