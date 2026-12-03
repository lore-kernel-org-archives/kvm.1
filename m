Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338870;
	b=rJ5Janpr/IRiOB7wdzRGpKQQyIVlzJ7izs9gq33QvGMhJvLH+j7BUoHCSQk3nIWuF0MF
	 rmBjJdLt79FJqHYaots50xWA2jvNX6EftOyMIZsFgF6II2hQgzUUiGj8Ts0XproMdo/8x
	 8V0czFCDbUq5BwC21nzKMoXcpaBUUjTKTWCFyJnCNrgJpix0xpS6CNUc+0xWOXxr7kEOJ
	 2/DGj7JydbWd3j1i1+qmTtoA8isNqvBfuVHvpVmGlojUuKR1Xn41wd1eZCr4HtiWJ1PmH
	 sjLAT1MoNc4mZxf/DmBB+ii8O7K/tnrGT0CDFdDO+FPnaJI5sj6fqewrXVqwM+G/9BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kavuOfpkwRfZCxNGph0n3TwLlVzeOd0SaRizLwNG58w=;
	b=LjDs7XYRHFdFrdYG2997S/MHy2YwlHNP/Ifecm49iee0kbLNSa3H+EvBgPa9k/MxogRF
	 Li249bCHW7Q/ajw0NSSmoLV3xcGRxQAHjqBVQcNB02bjcqEAaco5drT0kgcCgmOrh2qYU
	 Y1fA0o58YLYhwuMuyogkSGs1jaALDjVn2aC2vSHo0SB1Tqdv/W29l5DtUQbm3tCXQ6Wc3
	 yMkC5l10SWB5zcDwbE6BIvnxNC40ojcQzDF4xrdY99xABmjJOHcjwwFfgzsOa1BADOP47
	 IyR1BCVBvo4OfJVdiFKveGpvfEIkwVc9zuJnsYWYAih1pI6+DyZwpAC1/WgOT4EDBNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jrhilke.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z3YOKOa9;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA134606A681
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 23:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA134606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jrhilke.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z3YOKOa9
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdec55db650so181844a12.0
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 15:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796338868; x=1796943668; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kavuOfpkwRfZCxNGph0n3TwLlVzeOd0SaRizLwNG58w=;
        b=Z3YOKOa94WCXhO4q8qV3eabeKC8Uds0qM0j06gT8WREOuLbQDeJiFhA3lbWDNvsGEz
         ykLRznXVp28b8wr3s1el4IJTPn0AXS5NKULDHxY3hbSsvwtUaJoII83ZVBAY3vm81a+4
         cMhwt/zuZ/caf0Fvg/f7qeNSUOtD0JWuNylFmPgZh+TPArrkx7bEd2XILi3fAHvNzLTO
         Cewq7lTvhYnyzZtPgdX75iSgQtqBNz+Zp48Ok2A2qxs1nyH4ielDSfdi6j9GqHpwv5Ic
         riiFjkQ+SWstc/4BgZscNgf9z3daiHsWQuJpdS+6egJUFf/Mm1y9WOHi7vpH7iG8X/TY
         KX5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338868; x=1796943668;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kavuOfpkwRfZCxNGph0n3TwLlVzeOd0SaRizLwNG58w=;
        b=M+OfkDMaggvO1JrSc2SAXHFtHVsUWX/ihAXYeKn1IW29hqr9hkwO+xDMb6cVFLTayB
         uDhJ8cmQUDDcBtM39pjKmniHgugO+3YZ/rF32OD4p8/Gej5vznaKN7KSQyIKTwVtDclc
         Fb0FLPc+q26vwFcx2G7DXVkBZ5eKnzqwiN38vhN5exRQmjl42ONu8LpowSs7m/kIQyOl
         27jjxNRnQS/xWYGBwjxNe5Q9Xnagz66J/xNxnm+oI0+wBJEJtnLVSBfzxPfa2ry51psP
         brc4lBghOQzoR+dEURH9NWlVzcEM0wkSwIBoCmfJ3SrUwWQQwbPJSGGWKZT+3zAxPvgB
         PQNQ==
X-Forwarded-Encrypted: i=1; AL+hErEAX3jt3KxjI5XZyF4mLboQeJQyIefAc9B+k4c1Qfqe1bko+ft2QsUAxgDU9WwBf8/1A/c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OJ7TIKYmv8wjRxAANV69Qm2M6m7W+nnm8VbI4AeRFuvuXaKeX
	ifDRisteLY76SraztRDuGZz+49hGT7cevpVf81Uf/2y+6ltA/enXBzcpjDxF//Q1FMbONvWclFu
	miCa42TtV
X-Received: from pgu19.prod.google.com ([2002:a63:1453:0:b0:cdb:5b3d:11bd])
 (user=jrhilke job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:b78a:b0:3eb:34dd:74f3
 with SMTP id adf61e73a8af0-4156163d32emr235539637.11.1796338867885; Thu, 03
 Dec 2026 15:01:07 -0800 (PST)
Date: Thu,  3 Dec 2026 23:01:06 +0000
In-Reply-To: <20261203230106.32033-1-jrhilke@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203230106.32033-1-jrhilke@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203230106.32033-3-jrhilke@google.com>
Subject: [PATCH v11 2/2] vfio: selftests: Find devices that have VFIO selftest drivers
From: Josh Hilke <jrhilke@google.com>
To: Alex Williamson <alex@shazbot.org>
Cc: Josh Hilke <jrhilke@google.com>, David Matlack <dmatlack@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Sean Christopherson <seanjc@google.com>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Add list_supported_devices.sh to print the PCI addresses, names,
selftest driver paths, and current kernel driver bindings of devices on
the host that have a VFIO selftest driver. Group the output into
sections based on whether vfio-pci is loaded, whether the vfio-pci
denylist blocks the device, and whether a GPU requires an architecture
check at probe time.

Match NVIDIA GPUs by vendor ID and PCI display class, since nv_falcon
identifies compatible GPUs by reading BAR0 rather than by PCI device
ID. Group them under "Possibly supported", list the valid GPU
architectures, and warn that nv_falcon skips MSI tests.

Add -q to print only the PCI addresses of usable devices so scripts can
consume them or pass them to setup.sh, -a for use with -q to include
unusable devices as well, and -h to print usage and exit 0. Print a
message to stderr and exit non-zero when no devices are printed.

When vfio-pci is loaded with disable_denylist=Y, the script lists the
denylisted devices under "Supported (on denylist, but denylist
disabled):" and includes them in the -q output. When vfio-pci is not
loaded, the script lists all devices as unusable and omits them from -q
unless -a is also passed.

Document list_supported_devices.sh in
Documentation/driver-api/vfio-selftests.rst.

Example on a host with Intel IOAT, NVIDIA GPU, and Intel DSA devices
when vfio-pci is loaded with disable_denylist=N:

$ ./list_supported_devices.sh
Supported:
  0000:00:04.0 - Intel IOAT SKX [8086:2021] - lib/drivers/ioat/ioat.c (bound to ioatdma)
  ...

Possibly supported (depends on GPU architecture):
  0000:3b:00.0 - NVIDIA GPU [10de:1eb8] - lib/drivers/nv_falcon/nv_falcon.c (unbound)

  nv_falcon supports Kepler, Maxwell, Pascal, Volta, Turing, Ampere,
  Ada, and Hopper GPUs. It does not support send_msi() and will skip
  tests that try to send MSIs.

Unusable (available, but denylisted by the kernel):
  0000:6a:01.0 - Intel DSA SPR [8086:0b25] - lib/drivers/dsa/dsa.c (bound to idxd)
  ...

  To use denylisted devices, load vfio-pci with disable_denylist=Y
  (or boot the kernel with vfio_pci.disable_denylist=Y).

$ ./list_supported_devices.sh -q
0000:00:04.0
...
0000:3b:00.0

$ ./list_supported_devices.sh -q -a
0000:00:04.0
...
0000:3b:00.0
0000:6a:01.0
...

Suggested-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Josh Hilke <jrhilke@google.com>
---
 Documentation/driver-api/vfio-selftests.rst   |  16 +-
 tools/testing/selftests/vfio/Makefile         |   1 +
 .../vfio/scripts/list_supported_devices.sh    | 310 ++++++++++++++++++
 3 files changed, 324 insertions(+), 3 deletions(-)
 create mode 100755 tools/testing/selftests/vfio/scripts/list_supported_devices.sh

diff --git a/Documentation/driver-api/vfio-selftests.rst b/Documentation/driver-api/vfio-selftests.rst
index cfe7a3a06602..06e1e70f4416 100644
--- a/Documentation/driver-api/vfio-selftests.rst
+++ b/Documentation/driver-api/vfio-selftests.rst
@@ -31,9 +31,19 @@ Some VFIO selftests require a device with a supported driver implementation in
 the selftests library (see `Driver Framework`_), while other tests (such as
 basic PCI configuration space or reset tests) can use any arbitrary PCI device.
 
-This section will be expanded in the future to guide developers on how to find
-a device with a supported driver. In the meantime, the selftests library
-includes driver support for the following devices:
+Run ``list_supported_devices.sh`` to find devices on the host that have a
+supported selftest driver:
+
+.. code-block:: sh
+
+    tools/testing/selftests/vfio/scripts/list_supported_devices.sh
+
+The script prints each matching device's PCI address, name, selftest driver
+path, and current kernel driver binding, grouped by whether the device can be
+used with ``vfio-pci``. Pass ``-q`` to print only the PCI addresses of usable
+devices, or ``-q -a`` to include unusable devices.
+
+The selftests library includes driver support for the following devices:
 
 - Intel IGB Gigabit Ethernet controllers
 - Intel IOAT (I/O Acceleration Technology) DMA engines
diff --git a/tools/testing/selftests/vfio/Makefile b/tools/testing/selftests/vfio/Makefile
index 2c32c48db509..160aa989828f 100644
--- a/tools/testing/selftests/vfio/Makefile
+++ b/tools/testing/selftests/vfio/Makefile
@@ -16,6 +16,7 @@ TEST_GEN_PROGS += vfio_pci_sriov_uapi_test
 
 TEST_FILES += scripts/cleanup.sh
 TEST_FILES += scripts/lib.sh
+TEST_FILES += scripts/list_supported_devices.sh
 TEST_FILES += scripts/run.sh
 TEST_FILES += scripts/setup.sh
 
diff --git a/tools/testing/selftests/vfio/scripts/list_supported_devices.sh b/tools/testing/selftests/vfio/scripts/list_supported_devices.sh
new file mode 100755
index 000000000000..3a3ae152dfce
--- /dev/null
+++ b/tools/testing/selftests/vfio/scripts/list_supported_devices.sh
@@ -0,0 +1,310 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+source $(dirname -- "${BASH_SOURCE[0]}")/lib.sh
+
+# Devices that have a driver in tools/testing/selftests/vfio/lib/drivers/.
+# Keep in sync with the probe() routines in that directory. NVIDIA GPUs are
+# matched separately in is_nv_gpu() because nv_falcon_probe() matches on
+# vendor, PCI class, and PMC_BOOT_0 rather than PCI device ID.
+readonly DEVICES=(
+	"8086:0b25,Intel DSA SPR,dsa"
+	"8086:11fb,Intel DSA GNR-D,dsa"
+	"8086:1212,Intel DSA DMR,dsa"
+	"8086:2021,Intel IOAT SKX,ioat"
+	"8086:10c9,Intel 82576 Gigabit Ethernet Controller,igb"
+	"15b3:1011,Mellanox Connect-IB,mlx5"
+	"15b3:1012,Mellanox Connect-IB VF,mlx5"
+	"15b3:1013,Mellanox ConnectX-4,mlx5"
+	"15b3:1014,Mellanox ConnectX-4 VF,mlx5"
+	"15b3:1015,Mellanox ConnectX-4LX,mlx5"
+	"15b3:1016,Mellanox ConnectX-4LX VF,mlx5"
+	"15b3:1017,Mellanox ConnectX-5,mlx5"
+	"15b3:1018,Mellanox ConnectX-5 VF,mlx5"
+	"15b3:1019,Mellanox ConnectX-5 Ex,mlx5"
+	"15b3:101a,Mellanox ConnectX-5 Ex VF,mlx5"
+	"15b3:101b,Mellanox ConnectX-6,mlx5"
+	"15b3:101c,Mellanox ConnectX-6 VF,mlx5"
+	"15b3:101d,Mellanox ConnectX-6 Dx,mlx5"
+	"15b3:101e,Mellanox ConnectX-6 Dx VF,mlx5"
+	"15b3:101f,Mellanox ConnectX-6 LX,mlx5"
+	"15b3:1021,Mellanox ConnectX-7,mlx5"
+	"15b3:1023,Mellanox ConnectX-8,mlx5"
+	"15b3:1025,Mellanox ConnectX-9,mlx5"
+	"15b3:1027,Mellanox ConnectX-10,mlx5"
+	"15b3:2101,Mellanox ConnectX-10 NVLink-C2C,mlx5"
+	"15b3:a2d2,Mellanox BlueField integrated ConnectX-5,mlx5"
+	"15b3:a2d3,Mellanox BlueField integrated ConnectX-5 VF,mlx5"
+	"15b3:a2d6,Mellanox BlueField-2 integrated ConnectX-6 Dx,mlx5"
+	"15b3:a2dc,Mellanox BlueField-3 integrated ConnectX-7,mlx5"
+	"15b3:a2df,Mellanox BlueField-4 integrated ConnectX-8,mlx5"
+)
+
+# Devices in DEVICES that are also on the vfio-pci denylist. Keep in sync with
+# vfio_pci_dev_in_denylist() in drivers/vfio/pci/vfio_pci.c.
+readonly DENYLIST=(
+	"8086:0b25"
+)
+
+readonly DISABLE_DENYLIST=/sys/module/vfio_pci/parameters/disable_denylist
+readonly VFIO_PCI_DRIVER=/sys/bus/pci/drivers/vfio-pci
+readonly PCI_VENDOR_ID_NVIDIA=10de
+readonly PCI_BASE_CLASS_DISPLAY=3
+
+function is_vfio_pci_loaded() {
+	[ -d "${VFIO_PCI_DRIVER}" ]
+}
+
+function is_denylisted() {
+	local id
+
+	for id in "${DENYLIST[@]}"; do
+		[ "${id}" = "${1}" ] && return 0
+	done
+
+	return 1
+}
+
+function is_denylist_enforced() {
+	local value
+
+	read -r value 2>/dev/null < "${DISABLE_DENYLIST}"
+	[ "${value}" != "Y" ]
+}
+
+function is_blocked() {
+	if ! is_vfio_pci_loaded; then
+		return 0
+	fi
+
+	is_denylisted "${1}" && is_denylist_enforced
+}
+
+function is_nv_gpu() {
+	local bdf="${1}"
+	local id="${2}"
+	local class
+
+	if [[ "${id}" != "${PCI_VENDOR_ID_NVIDIA}:"* ]]; then
+		return 1
+	fi
+
+	read -r class < "/sys/bus/pci/devices/${bdf}/class"
+	[ $((class >> 16)) -eq ${PCI_BASE_CLASS_DISPLAY} ]
+}
+
+function print_device_name_and_driver() {
+	local bdf="${1}"
+	local id="${2}"
+	local entry
+
+	for entry in "${DEVICES[@]}"; do
+		if [ "${entry%%,*}" = "${id}" ]; then
+			echo "${entry#*,}"
+			return 0
+		fi
+	done
+
+	if is_nv_gpu "${bdf}" "${id}"; then
+		echo "NVIDIA GPU,nv_falcon"
+		return 0
+	fi
+
+	return 1
+}
+
+denylisted_devices=()
+allowed_devices=()
+quiet_devices=()
+nv_gpus=()
+section_printed=""
+
+# Print a section header and indented device lines.
+# ${1}: Section header text.
+# ${2}...: Formatted device lines to print under the header.
+# Return 0 if at least one device line was printed. Return 1 otherwise.
+function print_section() {
+	local header="${1}"
+	local device
+
+	shift
+	if [ $# -eq 0 ]; then
+		return 1
+	fi
+
+	[ "${section_printed}" ] && echo
+	section_printed="true"
+
+	echo "${header}"
+	for device in "$@"; do
+		echo "  ${device}"
+	done
+}
+
+# Keep in sync with nv_gpu_arch_lookup() in
+# tools/testing/selftests/vfio/lib/drivers/nv_falcon/nv_falcon.c.
+function print_nv_falcon_note() {
+	echo
+	echo "  nv_falcon supports Kepler, Maxwell, Pascal, Volta, Turing, Ampere,"
+	echo "  Ada, and Hopper GPUs. It does not support send_msi() and will skip"
+	echo "  tests that try to send MSIs."
+}
+
+function print_denylist_note() {
+	echo
+	echo "  To use denylisted devices, load vfio-pci with disable_denylist=Y"
+	echo "  (or boot the kernel with vfio_pci.disable_denylist=Y)."
+}
+
+function usage() {
+	cat >&2 <<EOF
+Usage: $0 [-q] [-a] [-h]
+
+Options:
+  -q  Print only the PCI addresses of usable devices.
+  -a  Include unusable devices when used with -q.
+  -h  Print this help message.
+EOF
+}
+
+function format_device_line() {
+	local current_driver
+	local driver="${4}"
+	local name="${3}"
+	local bdf="${1}"
+	local id="${2}"
+	local binding
+
+	current_driver=$(get_driver "${bdf}")
+	if [ "${current_driver}" ]; then
+		binding="bound to ${current_driver}"
+	else
+		binding="unbound"
+	fi
+
+	echo "${bdf} - ${name} [${id}] - lib/drivers/${driver}/${driver}.c (${binding})"
+}
+
+# Scan /sys/bus/pci/devices for supported devices. Populate quiet_devices in
+# quiet mode, or allowed_devices, nv_gpus, and denylisted_devices otherwise.
+# ${1}: Non-empty to enable quiet mode.
+# ${2}: Non-empty to include unusable devices in quiet mode.
+function scan_devices() {
+	local quiet="${1}"
+	local all="${2}"
+	local vendor
+	local driver
+	local device
+	local entry
+	local line
+	local name
+	local bdf
+	local id
+
+	for bdf in $(ls /sys/bus/pci/devices); do
+		read -r vendor < "/sys/bus/pci/devices/${bdf}/vendor"
+		read -r device < "/sys/bus/pci/devices/${bdf}/device"
+		printf -v id "%04x:%04x" "${vendor}" "${device}"
+
+		entry=$(print_device_name_and_driver "${bdf}" "${id}") || continue
+
+		if [ "${quiet}" ]; then
+			if [ "${all}" ] || ! is_blocked "${id}"; then
+				quiet_devices+=("${bdf}")
+			fi
+			continue
+		fi
+
+		IFS=',' read -r name driver <<< "${entry}"
+		line=$(format_device_line "${bdf}" "${id}" "${name}" "${driver}")
+		if is_denylisted "${id}"; then
+			denylisted_devices+=("${line}")
+		elif [ "${driver}" = "nv_falcon" ]; then
+			nv_gpus+=("${line}")
+		else
+			allowed_devices+=("${line}")
+		fi
+	done
+}
+
+function print_devices() {
+	if ! is_vfio_pci_loaded; then
+		if print_section "Unusable (available, but vfio-pci not loaded):" \
+				"${allowed_devices[@]}" "${nv_gpus[@]}" && \
+		   [ ${#nv_gpus[@]} -gt 0 ]; then
+			print_nv_falcon_note
+		fi
+
+		if print_section \
+			"Unusable (available, but vfio-pci not loaded, and denylisted by the kernel):" \
+			"${denylisted_devices[@]}"; then
+			print_denylist_note
+		fi
+		return
+	fi
+
+	print_section "Supported:" "${allowed_devices[@]}"
+
+	if ! is_denylist_enforced; then
+		print_section "Supported (on denylist, but denylist disabled):" \
+			"${denylisted_devices[@]}"
+	fi
+
+	if print_section "Possibly supported (depends on GPU architecture):" \
+			"${nv_gpus[@]}"; then
+		print_nv_falcon_note
+	fi
+
+	if is_denylist_enforced && \
+	   print_section "Unusable (available, but denylisted by the kernel):" \
+			 "${denylisted_devices[@]}"; then
+		print_denylist_note
+	fi
+}
+
+function main() {
+	local printed=""
+	local quiet=""
+	local all=""
+	local bdf
+	local opt
+
+	while getopts "qah" opt; do
+		case "${opt}" in
+			q) quiet="true" ;;
+			a) all="true" ;;
+			h) usage; exit 0 ;;
+			\?) usage; exit 1 ;;
+		esac
+	done
+
+	if [ "${all}" ] && [ -z "${quiet}" ]; then
+		usage
+		exit 1
+	fi
+
+	scan_devices "${quiet}" "${all}"
+
+	if [ "${quiet}" ]; then
+		for bdf in "${quiet_devices[@]}"; do
+			echo "${bdf}"
+			printed="true"
+		done
+	elif [ ${#allowed_devices[@]} -gt 0 ] || \
+	     [ ${#nv_gpus[@]} -gt 0 ] || \
+	     [ ${#denylisted_devices[@]} -gt 0 ]; then
+		print_devices
+		printed="true"
+	fi
+
+	if [ -z "${printed}" ]; then
+		if [ "${quiet}" ] && [ -z "${all}" ]; then
+			echo "No usable devices found (run without -q for details)" >&2
+		else
+			echo "No devices with a VFIO selftest driver found." >&2
+		fi
+		return 1
+	fi
+}
+
+main "$@"
-- 
2.56.1.915.g69d5ec7298-goog

