From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Sat, 25 Sep 2021 10:27:28 +0000
Message-ID: <134618.c927101032@nixpkgs.nixlore.dev>
In-Reply-To: <134618@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#issuecomment-927101032
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be a timing-related bug that's dependent on hardware. Maybe `Connection established.` is only shown in an intermediate state.
