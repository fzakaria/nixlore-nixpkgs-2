From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Fri, 12 Mar 2021 00:21:38 +0000
Message-ID: <116005.c797145029@nixpkgs.nixlore.dev>
In-Reply-To: <116005@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#issuecomment-797145029
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The imports `functools` and `shutil` can be removed from the following files: `libmat2/exiftool.py`, `libmat2/video.py`.
