From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: 2.1.1 -> 2.1.2
Date: Thu, 31 Dec 2020 23:17:09 +0000
Message-ID: <107550.c753223561@nixpkgs.nixlore.dev>
In-Reply-To: <107550@nixpkgs.nixlore.dev>
References: <107550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107550#issuecomment-753223561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107550` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 packages failed to build and are new build failures:

- python37Packages.heudiconv
- python37Packages.nilearn
- python37Packages.nipype
- python37Packages.pybids
- python38Packages.nilearn
- python38Packages.nipype
- python38Packages.pybids

17 packages built:

- python37Packages.dcmstack
- python37Packages.dicom2nifti
- python37Packages.dipy
- python37Packages.nibabel
- python37Packages.nipy
- python37Packages.nitime
- python37Packages.pydicom
- python38Packages.dicom2nifti
- python38Packages.dipy
- python38Packages.nibabel
- python38Packages.nipy
- python38Packages.pydicom
- python39Packages.dicom2nifti
- python39Packages.dipy
- python39Packages.nibabel
- python39Packages.nipy
- python39Packages.pydicom

cfn-lint
```
/build/source/test/unit/rules/functions/test_sub_needed.py:30: DeprecationWarning: invalid escape sequence \$
```
