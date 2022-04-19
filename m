From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 19 Apr 2022 06:45:36 +0000
Message-ID: <141883.c1102154539@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1102154539
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By applying a questionable and overfitting patch atop cmake, I managed to cut the hacky list of regex by half.
https://github.com/NickCao/nixpkgs/commit/8cd585437ca1f895b8886dba20d9e677a2bb8a8a
