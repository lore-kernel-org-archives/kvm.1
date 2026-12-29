Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.142.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532359;
	b=NhdG3/5chaWy6p7Lk1pDbikFz51wTHak10FUssc0BpAeQUzbwWtDfkYgifhRH04nvA9t
	 vbG3soIDdNQqdaj9Mv+5qvRq9o9C2G3nJ3W8hQbXEtoXZ0deKJAa3ciW+1B2nFRmlCojE
	 m/rDDCqClkB4xXY48IdcmlUGLz/Ql2vQKrnE+RYmbs4eCYoa3ZZhfY2z0t+eNAUwPC+I8
	 +C4Vg5XzxLEEC2xFAztc0/V9ayDLCAqToesrMB0KfHTw40hZxvV6oRkJpmaCDG1JasZ9T
	 1oPL12BqVhVFSZ7WDwzIL8A/DucihjVt057duEEXk/6yun7wfeXmhgWB26dBNyznTbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532359;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wim0vcMBps/KWlIxOeHGe1+sWpCGfB3sD4DW0pXv2Mo=;
	b=wx5KKs9hRiZdv1r69yske/fM672Dji6cmV1Tqfzh9gIPQqKptKuphUQBJtsgALAdjKQZ
	 bqV5IUE6bKygDwbam05SxtBn5V83at42YMaTl1CUoNGAbWFbrSNfFVHBU27yDvxgDwhQM
	 TZL9hcrvYZxMV3t3BopuCdQ5HP60PgLZa670OloIAS13dtV3IqjWhz7Kc7U45GOwMT3kF
	 xXDSYbq8WJe6DVQRiW+YHozaehMnhGdAKodCYwAiRGmg+HNQ/EEXnYauKx1OhuuJ2s7Wn
	 t88DgvFwywu+YepZF8qmv2nIqk0oia7QGJLXNPKLhMJ+aYT7dWknxOO5jMFi7XFFeaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=13.76.142.27
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.142.27])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 515AB606A31F;
	Tue, 29 Dec 2026 08:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 515AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEAGjxjpbDNrr3M1AA--.64234S2;
	Tue, 29 Dec 2026 16:19:01 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: dmatlack@google.com,
	kvm@vger.kernel.org
Cc: alex@shazbot.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	jrhilke@google.com
Subject: [PATCH] vfio: selftests: Restore driver_override before rebinding devices
Date: Tue, 29 Dec 2026 16:18:45 +0800
Message-Id: <20261229081845.1907213-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:MgGowEAGjxjpbDNrr3M1AA--.64234S2
X-Coremail-Antispam: 1UD129KBjvJXoWxuF1UWw18Aw4rJw15tF17GFg_yoW5KryUpa
	4rua4F9r10qF4ktr1Du3WUZFWrJa1kAFWI9rW8Jrya9r13ArZaqrWSyF15tr13u39aq3Za
	kFySyry0gF1Uu3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvab7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Gr0_Cr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r126r1D
	MxkIecxEwVAFwVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s
	026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_
	JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20x
	vEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE
	14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyT
	uYvjxUkS4iDUUUU
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMSAmszYmwCAgABsH

For a device bound to vfio-pci via driver_override, cleanup.sh clears
the override before trying to bind the device back to vfio-pci. The
device no longer matches the driver, so the bind fails with ENODEV
and cleanup leaves the device unbound.

Save the original override in the existing per-device marker file
and restore it before rebinding the original driver. Save an unset
override as an empty string so that cleanup clears it instead of
writing the literal sysfs placeholder "(null)".

Quote the saved value and use printf so that whitespace and values
such as "-n" survive the round trip.

Verified with QEMU pci-testdev devices and an emulated Intel IOMMU.

Developed with assistance from OpenAI Codex.

Fixes: fd134b0f2f8e ("vfio: selftests: Add a script to help with running VFIO selftests")
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 tools/testing/selftests/vfio/scripts/cleanup.sh |  2 +-
 tools/testing/selftests/vfio/scripts/lib.sh     | 10 +++-------
 tools/testing/selftests/vfio/scripts/setup.sh   |  9 ++++++++-
 3 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/vfio/scripts/cleanup.sh b/tools/testing/selftests/vfio/scripts/cleanup.sh
index 69c922d8aafb..ddec26440659 100755
--- a/tools/testing/selftests/vfio/scripts/cleanup.sh
+++ b/tools/testing/selftests/vfio/scripts/cleanup.sh
@@ -15,5 +15,5 @@ function cleanup_devices() {
 
 		if [ -f ${device_dir}/driver_override ]; then
-			clear_driver_override ${device_bdf}
+			set_driver_override ${device_bdf} "$(cat "${device_dir}/driver_override")"
 		fi
 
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
index 7eacd301f0c7..d0a3a5a1d628 100755
--- a/tools/testing/selftests/vfio/scripts/setup.sh
+++ b/tools/testing/selftests/vfio/scripts/setup.sh
@@ -21,4 +21,5 @@ function main() {
 	local numvfs
 	local driver
+	local driver_override
 	local opt
 
@@ -59,5 +60,12 @@ function main() {
 		fi
 
+		# sysfs reports an unset driver_override as "(null)".
+		IFS= read -r driver_override < /sys/bus/pci/devices/${device_bdf}/driver_override
+		if [ "${driver_override}" = "(null)" ]; then
+			driver_override=""
+		fi
+
 		mkdir -p ${device_dir}
+		printf '%s\n' "${driver_override}" > "${device_dir}/driver_override"
 
 		numvfs=$(get_sriov_numvfs ${device_bdf})
@@ -74,5 +82,4 @@ function main() {
 
 		set_driver_override ${device_bdf} vfio-pci
-		touch ${device_dir}/driver_override
 
 		bind ${device_bdf} vfio-pci

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.34.1

