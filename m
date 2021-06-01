From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: init at 31.0.0p1
Date: Tue, 01 Jun 2021 06:53:28 +0000
Message-ID: <124992.c851872167@nixpkgs.nixlore.dev>
In-Reply-To: <124992@nixpkgs.nixlore.dev>
References: <124992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124992#issuecomment-851872167
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg fails too. We can create adb-boringssl package with required revision of boringssl as it's only required by adb. Using nixpkgs's boringssl also fails.
