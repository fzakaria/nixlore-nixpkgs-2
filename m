From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pydicom: 2.1.2 -> 2.2.2, python3Packages.pynetdicom: 2.0.0 -> 2.0.0
Date: Tue, 28 Dec 2021 19:07:56 +0000
Message-ID: <152381.r841054329@nixpkgs.nixlore.dev>
In-Reply-To: <152381@nixpkgs.nixlore.dev>
References: <152381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152381#pullrequestreview-841054329
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 152381 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  4 packages marked as broken and skipped:

- python38Packages.nipype
- python38Packages.pybids
- python39Packages.nipype
- python39Packages.pybids    1 package failed to build:

- python38Packages.pynetdicom    20 packages built:

- expliot
- intensity-normalization (python39Packages.intensity-normalization)
- python38Packages.dicom2nifti
- python38Packages.dipy
- python38Packages.intensity-normalization
- python38Packages.nibabel
- python38Packages.nilearn
- python38Packages.nipy
- python38Packages.nitime
- python38Packages.nitransforms
- python38Packages.pydicom
- python39Packages.dicom2nifti
- python39Packages.dipy
- python39Packages.nibabel
- python39Packages.nilearn
- python39Packages.nipy
- python39Packages.nitime
- python39Packages.nitransforms
- python39Packages.pydicom
- python39Packages.pynetdicom

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
