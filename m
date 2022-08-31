From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Frog cannot launch
Date: Wed, 31 Aug 2022 00:32:01 +0000
Message-ID: <188331.c1232311460@nixpkgs.nixlore.dev>
In-Reply-To: <188331@nixpkgs.nixlore.dev>
References: <188331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188331#issuecomment-1232311460
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the explanation, @jtojnar . Simply putting `gobject-introspection` into `nativeBuildInputs` did build and run the app (at least in the recent commits).
