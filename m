From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordzy-cursor-theme: 0.1.0 -> 0.6.0
Date: Wed, 06 Jul 2022 19:36:26 +0000
Message-ID: <179488.r1030605397@nixpkgs.nixlore.dev>
In-Reply-To: <179488@nixpkgs.nixlore.dev>
References: <179488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179488#pullrequestreview-1030605397
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice change with `stdenvNoCC`.
I am not sure why we wanted to change it from `index.theme` to `cursor.theme` 🤷‍♂️
The package builds and the files are there, so if it works for you I think it is fine.

Reviewed-by: Alexnortung <Alexnortung@users.noreply.github.com>
