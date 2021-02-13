From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseeffects: 4.8.4 -> 5.0.0, pulseeffects-legacy: init at 4.8.4
Date: Sat, 13 Feb 2021 02:37:42 +0000
Message-ID: <112591.c778549373@nixpkgs.nixlore.dev>
In-Reply-To: <112591@nixpkgs.nixlore.dev>
References: <112591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112591#issuecomment-778549373
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After IRC discussion, I have decided to deprecate the old attribute name to avoid people being confused why it crashes. See https://github.com/wwmm/pulseeffects/issues/891 and https://github.com/wwmm/pulseeffects/issues/874
