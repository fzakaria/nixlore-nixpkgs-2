From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-builder: fix eval failure
Date: Sun, 23 Jul 2023 09:12:32 +0000
Message-ID: <244993.c1646789062@nixpkgs.nixlore.dev>
In-Reply-To: <244993@nixpkgs.nixlore.dev>
References: <244993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244993#issuecomment-1646789062
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a particular reason why `darwin.linux-builder` wants to avoid depending on a `stateVersion` rather than simply setting one?
