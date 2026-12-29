Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=138.2.182.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530393;
	b=mIijU6PItEb5qKdB3CyjYGtCHJHn/kacBj2MogsXMlnZ08Qsh1NCdwQiXtFZWQLbol8k
	 NDq3pbKFnisZVbDpoa8RmYukqjJl5fWfVU5JOyCcyjARvBoR4bCP/64rT0geUQRq91s5F
	 STcbaub/mi/wZhxburDOJC/+oWoKmwHHNx5+2wGHeeaPUX2MPgfhATYd4jvRbHzROTaur
	 ztqd9T5eC4NCp6ZLzo2paXwoS+N1A8U8SAqOCKc2/5/4W3xhAyOQ4QiaovH90AtVukVtA
	 1MiFVvPtPAEjKK+7yyItUPeqZoRpsmLKGs/O9k+AWj8bA5nQsij3prXXLU700MW3JkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530393;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=O3pnskEcRVDXla8NQB3quu9zgsO5f7DHCjaXH2RCo5c=;
	b=jP0NofGn+TqN/8RlN7pj2X9zCf7ml1jwi4vK1DE9v0BtVM7Se28bHFK7Vggc9QJ0Nx9r
	 O3ELFMm97G3NrhvG9NFxkYW8cRxGghlhXUck9jHcG5ilEU3bjrDDwNU1bO1P/YgCyXqxI
	 1A8gGQ78dcSEL2djd4YIn3ChzDpp8PMdp6ROErE5bLhr4GFZqXNWivj+YHnsMJTOLU2Yj
	 7b5llTUpBgbrbmJVpl+W9sZ1wH1lqdni5qaQ0oEwNr44KUGdhekEhPqi6CsK8Uovx+WtY
	 MD0uGT7C1BiAvx1KUVq4g9QGwNP0mjXDcvDn1MIL8I4nADIdv6TlAS3XVmjIS4LJw0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=138.2.182.238
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [138.2.182.238])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 667C3606A31F;
	Tue, 29 Dec 2026 07:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowECGj+tAZTNrn1k1AA--.63959S2;
	Tue, 29 Dec 2026 15:46:20 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: dmatlack@google.com,
	kvm@vger.kernel.org
Cc: alex@shazbot.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	jrhilke@google.com
Subject: [PATCH] vfio: selftests: Continue setup after an already configured device
Date: Tue, 29 Dec 2026 15:46:06 +0800
Message-Id: <20261229074606.1905234-1-zengwenzheng@ncti-gba.cn>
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
X-CM-TRANSID:MgGowECGj+tAZTNrn1k1AA--.63959S2
X-Coremail-Antispam: 1UD129KBjvJXoW7KrWxGryrGw18Cr15Ar1UJrb_yoW8Xr1kp3
	4ru3sY9rn7WF1xK3Wj9r4rCFW5Krs7AF1rC3yDGrnFgr1vqrWftrWaya1DA343Gay8AF15
	A342ya4F9rWUGaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvab7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Gr0_Cr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r126r1D
	MxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s
	026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_
	JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20x
	vEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE
	14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyT
	uYvjxUyK0mUUUUU
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMSAmszYmwCAgAAsG

When setup.sh encounters a device that has already been set up, it
exits successfully without processing the remaining devices. For
example, with two initially unbound devices, running

  bash setup.sh 0000:00:05.0
  bash setup.sh 0000:00:05.0 0000:00:06.0

leaves 0000:00:06.0 unbound and missing from the list used by run.sh.

Skip only the current device so that subsequent devices are still
bound to vfio-pci. Keep the initial validation of all devices intact.

Developed with assistance from OpenAI Codex.

Fixes: fa246a1d06d7 ("vfio: selftests: Split run.sh into separate scripts")
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 tools/testing/selftests/vfio/scripts/setup.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/vfio/scripts/setup.sh b/tools/testing/selftests/vfio/scripts/setup.sh
index 7eacd301f0c7..3847e84cf6cb 100755
--- a/tools/testing/selftests/vfio/scripts/setup.sh
+++ b/tools/testing/selftests/vfio/scripts/setup.sh
@@ -54,8 +54,8 @@ function main() {
 	for device_bdf in "${device_bdfs[@]}"; do
 		device_dir=${DEVICES_DIR}/${device_bdf}
 		if [ -d "${device_dir}" ]; then
-			echo "${device_bdf} has already been set up, exiting."
-			exit 0
+			echo "${device_bdf} has already been set up, skipping."
+			continue
 		fi
 
 		mkdir -p ${device_dir}

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.34.1

