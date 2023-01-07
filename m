From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_6.0: 6.0.403 -> 6.0.405
Date: Sat, 07 Jan 2023 06:02:17 +0000
Message-ID: <206767.c1374388289@nixpkgs.nixlore.dev>
In-Reply-To: <206767@nixpkgs.nixlore.dev>
References: <206767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206767#issuecomment-1374388289
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jackett test failure is due to a test that expects a specific year. The test pass when I created the PR in 2022, but fails in 2023 :facepalm:
