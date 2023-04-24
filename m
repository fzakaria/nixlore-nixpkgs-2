From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_1: init at 12.1.1; cudnn: don't break cudaPackages
Date: Mon, 24 Apr 2023 14:42:35 +0000
Message-ID: <227962.c1520302153@nixpkgs.nixlore.dev>
In-Reply-To: <227962@nixpkgs.nixlore.dev>
References: <227962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227962#issuecomment-1520302153
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI it looks like this requires the `nvidia_x11_latest` geforce driver, I checked the tesla driver releases and there hasn't been one for the `530` branch yet.
