From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.gdcm: 3.0.6 -> 3.0.7
Date: Mon, 06 Jul 2020 16:26:48 +0000
Message-ID: <92377.r443228878@nixpkgs.nixlore.dev>
In-Reply-To: <92377@nixpkgs.nixlore.dev>
References: <92377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92377#pullrequestreview-443228878
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/92377
2 packages failed to build:
python37Packages.dicom2nifti python38Packages.dicom2nifti

3 packages built:
gdcm python37Packages.gdcm python38Packages.gdcm
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
