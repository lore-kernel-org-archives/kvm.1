Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798628499;
	b=flTkXMRgNHNCOS5rI6Fskjh+ySCgk+4I/wbw/YJX3D0wg3UUbQI72jptYhtW/H2YHwJR
	 ErwVu94keddRc7MtGlYslfdGJjV7qC9yCiSCzbUUE19TrXS6/9A4vIbMNcVx/tQW80Inm
	 6LPdGoOqgZh4zJxpVdZkvSGl1ZoW1PP0zrwejrKXnucDGdudAmYiwHn+iIMw5F8aoP6vm
	 /0/7uNyRomwjljmKgFMgtCp3A7Tib5hWKlCL9rBLta6Uq/xd+/2jkcaayBjSreSBe7/Wh
	 ZFWvrNnoCRlqOTCreG4bzWp/ArmAbHKfW07/zB3wwlcq/kEKvDrJOljeInlrFvOy3/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628499;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8ikfkjvApg2/DN7XRXeO2pE2KFC8I2J9eDOQUF8jqTc=;
	b=q/iWg6NIDC/ooNxnOJhZqmZi2dkKtkcGilCiQod1tBgkbyB2LKRbC4XY6W2bT+0FchuO
	 GjhA+xMg07pGMq7riHRg6NxWxSim2gJLWFuJC6RFYqk/AaG959xA5NQvlSciQ3fT+Ii7I
	 fLFRO8Fxnb5Tp4aJZNVrOkrScc+9O596Pj23j9gbDxs77dJ+qd5KT/JvM9yzW/NTTe3Do
	 345kLXiKhe7kI45BzJH66ucABdw3t3ld/DMOImeLwo/6iuaPZV2otPp7AU+mhdDhq2lu7
	 YefO2FYGP3S7dYrK7QmSyerA5vExMRMH01sPcFzI++xTrIDHL+PUeI+FywizOi6VXiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INVcsib3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19B9606A31F;
	Wed, 30 Dec 2026 11:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INVcsib3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798628497;
	b=M/dsmpxTJWSIdnDyckwGoL1whGa72R3wbkd5AwVOvyUZYiOc5DlDkImaJqkF3SyTobkn
	 r6nFc7P2wcXOdcmUjeHTiqQlTjfo5knu+gSRMPXOqJRqqaouuVtKmJ7rXp4yxkGYBDSmY
	 8sV1Bpsq/5yji7C7EG7Kclvxr7SRoxY1xyrn04uYQwpqS4DjxF/wdgL197LA+7KLKeA7s
	 uneIUM1yM4oqya/Mj3K5z4G1vYvXHcdE1BLAWe/AYEicQXHUepEOyQBOsrxdEgfvOU3y3
	 oBWdHY3aeBh0S3JpOXIRK15gP6WVIn60z0JqL7asisEND337CqY5SVXwlWxIY8m4q0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798628497;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8ikfkjvApg2/DN7XRXeO2pE2KFC8I2J9eDOQUF8jqTc=;
	b=LMzbmr/v1lLquuFipNkQdkyBpbSDFANdVMuPJ6n+beNozS0EGcx9La5Kz6Fk2fWS4Y5V
	 +dUyexFWxToKMhyayElUmZpkxn9N2nac7Qze1zCXckkL2c9qFbPBcxOVT+LHQ7owDPxQD
	 KJnxSvy6kGZOTMW//GhpxFdDqj/GNzIij0Ie+j1eHysAgVjPbPFwZZlghzV+N5hxxnmgh
	 HT+MBNyif7zIm1d6bBWjFM69knx/w1ljakzs9dFNp1TeRx/49m45WKBs2sMwHr4O6UgYw
	 X5Av9hgileWAZy9rDBfglpYAgIUArqVtA4St78RwoAT767NJOWrDPJvbooNQTfeOveA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 176111F000DA;
	Wed, 30 Dec 2026 11:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628497;
	bh=8ikfkjvApg2/DN7XRXeO2pE2KFC8I2J9eDOQUF8jqTc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=INVcsib31Qp1C+C+5wFqNYk/vTww8cdou12FmqiT0NKZiGOEKzGKp1n5uC19sVh0G
	 mbefPoTrltE6nIOKZ7JfhngJxSMBwH//va1I7YCx9Mk45gIcwNZ3AT1olbYpcz1B1N
	 tflLOA9tkjpEQDk+wK3H+Ca2WmKEExaexXfbCWD5gMJYTG7Dfxe+gPLun9ylb6vxdj
	 Lm8Y6ctbQbk0iFe9Xw8Ex0B8+Kc860xAuFUvr4uUl6xef1Ho2TFrMtGnat1rJnLyJG
	 2D02/rpjMTakJyfpEwylZWZErftChbp5zjDhmfMTUVYsD7L7h4j6uUraGeeLCl/nt8
	 gAespt3ZLoNKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6BDD658AAD;
	Wed, 30 Dec 2026 11:01:36 +0000 (UTC)
From: zengwenzheng via B4 Relay <devnull+zengwenzheng.ncti-gba.cn@kernel.org>
Date: Wed, 30 Dec 2026 19:01:33 +0800
Subject: [PATCH v2] vfio: selftests: Restore driver_override after
 rebinding devices
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-vfio-override-v2-1-96f690e6c599@ncti-gba.cn>
X-B4-Tracking: v=1; b=H4sIAIzkNGsC/y2OwQ6CMBBEf4X0bAktaMGT/2E4tGWha+LWtIgK4
 d+l6GnyJjszu7AIASGyc7awABNG9LSBPGTMOk0DcOw2ZrKQJyHLgk89eu4nCAE74FVVdapTWpk
 a2JZ5BOjxvfdd2x/Hp7mBHVNJujA6AjdBk3XJumukZDuMow+f/Y9JpPh/UjZFLerqmIumUFKUX
 PAZaHgBzW7TC9kR+WB0bom167p+AWXdqzPSAAAA
X-Change-ID: 20261230-vfio-override-444d7d7a7b8e
To: kvm@vger.kernel.org, dmatlack@google.com
Cc: jrhilke@google.com, alex@shazbot.org, shuah@kernel.org, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798628495; l=5584;
 i=zengwenzheng@ncti-gba.cn; s=nctigba01; h=from:subject:message-id;
 bh=yizr8O/IDmGboQbh+JniZM2Tg0wsG4HVZmeP638duOU=;
 b=IVz+2Dn1b2v4NGgEC67pmIo91DNXQoux94zAhNBWRaA1vy9SLunyOh4dri29AkewhLKWh1BSJ
 ZP5IdoEBODlCKGb9hamwGVT9SufJ8bP7CsyxPHFai9wy6E39hAkcwm+
X-Developer-Key: i=zengwenzheng@ncti-gba.cn; a=ed25519;
 pk=mzZOBwIIcXrlIx91GE+d+0VlVsFSE6X9j6CF09cRh+8=
X-Endpoint-Received: by B4 Relay for zengwenzheng@ncti-gba.cn/nctigba01
 with auth_id=2044
X-Original-From: zengwenzheng <zengwenzheng@ncti-gba.cn>
Reply-To: zengwenzheng@ncti-gba.cn
Content-Transfer-Encoding: 7bit

From: zengwenzheng <zengwenzheng@ncti-gba.cn>

Clearing driver_override before rebinding a device that needs the
override to match vfio-pci makes bind fail with ENODEV. Conversely,
the saved override need not match the original driver, since writing
driver_override does not change an existing binding.

Keep the temporary vfio-pci override when rebinding vfio-pci and
clear it for normal PCI ID matching when rebinding other drivers.
Restore the saved override after binding, or directly if the device
was originally unbound. Record it only after setup changes it.

Use printf and quote the value to preserve whitespace and strings
such as "-n". Keep the saved state if rebinding fails and remove
the temporary binding marker once unbound so cleanup can retry.

Developed with assistance from OpenAI Codex.

Fixes: fd134b0f2f8e ("vfio: selftests: Add a script to help with running VFIO selftests")
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
Changes in v2:
- Restore driver_override after rebinding. The saved value can differ
  from the bound driver, as pointed out in the review of v1.
- Save the override marker only after the sysfs write succeeds.
- Keep the recovery state and report failure if rebinding fails.

I reproduced the ENODEV failures with pci-serial and vfio-pci in QEMU
by writing "none" to driver_override while each driver was bound.
Both bindings and overrides were restored with v2. I also injected
setup and bind failures in the guest to check rollback and retry.

Link to v1: https://lore.kernel.org/r/20261229081845.1907213-1-zengwenzheng@ncti-gba.cn/

Review: https://lore.kernel.org/r/sashiko-outbox-291275@kernel.org/
---
 tools/testing/selftests/vfio/scripts/cleanup.sh | 29 ++++++++++++++++++++-----
 tools/testing/selftests/vfio/scripts/lib.sh     | 10 +++------
 tools/testing/selftests/vfio/scripts/setup.sh   |  9 +++++++-
 3 files changed, 34 insertions(+), 14 deletions(-)

diff --git a/tools/testing/selftests/vfio/scripts/cleanup.sh b/tools/testing/selftests/vfio/scripts/cleanup.sh
index 69c922d8aafb..a97532976d9f 100755
--- a/tools/testing/selftests/vfio/scripts/cleanup.sh
+++ b/tools/testing/selftests/vfio/scripts/cleanup.sh
@@ -6,4 +6,6 @@ function cleanup_devices() {
 	local device_bdf
 	local device_dir
+	local driver
+	local ret=0
 
 	for device_bdf in "$@"; do
@@ -11,13 +13,27 @@ function cleanup_devices() {
 
 		if [ -f ${device_dir}/vfio-pci ]; then
-			unbind ${device_bdf} vfio-pci
+			if ! unbind ${device_bdf} vfio-pci; then
+				ret=1
+				continue
+			fi
+			rm "${device_dir}/vfio-pci" || return 1
 		fi
 
-		if [ -f ${device_dir}/driver_override ]; then
-			clear_driver_override ${device_bdf}
+		if [ -f ${device_dir}/driver ]; then
+			driver=$(cat "${device_dir}/driver")
+			# Keep the temporary override for vfio-pci, but let
+			# other drivers match their normal PCI IDs.
+			if [ -f "${device_dir}/driver_override" ] && [ "$driver" != vfio-pci ]; then
+				set_driver_override ${device_bdf} ""
+			fi
+			# Keep the saved state so a failed bind can be retried.
+			if ! bind ${device_bdf} "${driver}"; then
+				ret=1
+				continue
+			fi
 		fi
 
-		if [ -f ${device_dir}/driver ]; then
-			bind ${device_bdf} $(cat ${device_dir}/driver)
+		if [ -f ${device_dir}/driver_override ]; then
+			set_driver_override ${device_bdf} "$(cat "${device_dir}/driver_override")"
 		fi
 
@@ -28,9 +44,10 @@ function cleanup_devices() {
 		rm -rf ${device_dir}
 	done
+	return "${ret}"
 }
 
 function main() {
 	if [ $# = 0 ]; then
-		cleanup_devices $(ls ${DEVICES_DIR})
+		cleanup_devices $(ls ${DEVICES_DIR}) || return 1
 		rmdir ${DEVICES_DIR}
 	else
diff --git a/tools/testing/selftests/vfio/scripts/lib.sh b/tools/testing/selftests/vfio/scripts/lib.sh
index 9f05f29c7b86..557d8d9e6b75 100755
--- a/tools/testing/selftests/vfio/scripts/lib.sh
+++ b/tools/testing/selftests/vfio/scripts/lib.sh
@@ -6,6 +6,6 @@ function write_to() {
 	# Unfortunately set -x does not show redirects so use echo to manually
 	# tell the user what commands are being run.
-	echo "+ echo \"${2}\" > ${1}"
-	echo "${2}" > ${1}
+	echo "+ printf '%s\\n' \"${2}\" > ${1}"
+	printf '%s\n' "${2}" > ${1}
 }
 
@@ -35,8 +35,4 @@ function get_sriov_numvfs() {
 
 function set_driver_override() {
-	write_to /sys/bus/pci/devices/${1}/driver_override ${2}
-}
-
-function clear_driver_override() {
-	set_driver_override ${1} ""
+	write_to /sys/bus/pci/devices/${1}/driver_override "${2}"
 }
diff --git a/tools/testing/selftests/vfio/scripts/setup.sh b/tools/testing/selftests/vfio/scripts/setup.sh
index 7eacd301f0c7..5a5f68c5cd26 100755
--- a/tools/testing/selftests/vfio/scripts/setup.sh
+++ b/tools/testing/selftests/vfio/scripts/setup.sh
@@ -21,4 +21,5 @@ function main() {
 	local numvfs
 	local driver
+	local driver_override
 	local opt
 
@@ -59,4 +60,10 @@ function main() {
 		fi
 
+		# sysfs reports an unset driver_override as "(null)".
+		IFS= read -r driver_override < /sys/bus/pci/devices/${device_bdf}/driver_override
+		if [ "${driver_override}" = "(null)" ]; then
+			driver_override=""
+		fi
+
 		mkdir -p ${device_dir}
 
@@ -74,5 +81,5 @@ function main() {
 
 		set_driver_override ${device_bdf} vfio-pci
-		touch ${device_dir}/driver_override
+		printf '%s\n' "${driver_override}" > "${device_dir}/driver_override"
 
 		bind ${device_bdf} vfio-pci

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-vfio-override-444d7d7a7b8e

Best regards,
--  
zengwenzheng <zengwenzheng@ncti-gba.cn>


