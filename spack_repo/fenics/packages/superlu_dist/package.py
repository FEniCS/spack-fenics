# Copyright Spack Project Developers. See COPYRIGHT file for details.
#
# SPDX-License-Identifier: (Apache-2.0 OR MIT)

from spack_repo.builtin.packages.superlu_dist.package import SuperluDist as BuiltinSuperluDist

from spack.package import version


class SuperluDist(BuiltinSuperluDist):
    """SuperLU_DIST with additional releases."""

    version("9.4.0", sha256="6ce2cec76fc2ed1fdae37c815009ced14e9c5e8f1b190ad6a57cf13eb808b9ce")
    version("9.3.2", sha256="6e9d641bce30a0087c2275e281e6e856f202b61c86a2e9a09f328d31c8e7ee36")
    version("9.3.1", sha256="fa22640aacf6e8f26a2cc8642dec836fdc70f3351360b39eca65324ea1577cd5")
    version("9.3.0", sha256="fea235f3d04e60797dc36528b54c2e240c6ff84fa0f1fde637baa1ad1be450ee")
