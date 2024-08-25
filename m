From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Sun, 25 Aug 2024 15:04:59 +0000
Message-ID: <124963.c2308887545@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-2308887545
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe instead packaging something like [Epic Asset Manager](https://github.com/AchetaGames/Epic-Asset-Manager) would be better. I heard the dev mention that with the new binary releases, they were planning on implementing direct downloads and version management in the app

One of the developers of the app is considering adding prefixes and subfixes to launch options for the engine, so that means that one could hypothetically use Steam-run or launch the engine inside of a Distrobox container very easily once that is implemented. I think this would probably be a good approach for running the engine.
