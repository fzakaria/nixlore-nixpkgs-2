From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nibabel: 3.2.1 -> 3.2.2
Date: Thu, 10 Feb 2022 19:47:32 +0000
Message-ID: <158537.r879361835@nixpkgs.nixlore.dev>
In-Reply-To: <158537@nixpkgs.nixlore.dev>
References: <158537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158537#pullrequestreview-879361835
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/158537

4 packages marked as broken and skipped:
python310Packages.nipype python310Packages.pybids python39Packages.nipype python39Packages.pybids

1 package failed to build:
python310Packages.nilearn

15 packages built:
intensity-normalization python310Packages.dicom2nifti python310Packages.dipy python310Packages.intensity-normalization python310Packages.nibabel python310Packages.nipy python310Packages.nitime python310Packages.nitransforms python39Packages.dicom2nifti python39Packages.dipy python39Packages.nibabel python39Packages.nilearn python39Packages.nipy python39Packages.nitime python39Packages.nitransforms
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
