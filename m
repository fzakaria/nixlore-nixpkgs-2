From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.nibabel: 3.1.0 -> 3.1.1
Date: Mon, 06 Jul 2020 15:40:48 +0000
Message-ID: <92380.r443192275@nixpkgs.nixlore.dev>
In-Reply-To: <92380@nixpkgs.nixlore.dev>
References: <92380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92380#pullrequestreview-443192275
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/92380
8 packages failed to build:
python37Packages.dcmstack python37Packages.dicom2nifti python37Packages.heudiconv python37Packages.nipy python37Packages.nipype python38Packages.dicom2nifti python38Packages.nipy python38Packages.nipype

9 packages built:
python37Packages.dipy python37Packages.nibabel python37Packages.nilearn python37Packages.nitime python37Packages.pybids python38Packages.dipy python38Packages.nibabel python38Packages.nilearn python38Packages.pybids
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
