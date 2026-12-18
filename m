Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608258;
	b=azvdDHe3UBejSK95wYdsQUFiVZDF8kCEf++gq55c8hZ4ME6IpnCiHOCinas/rAbOBuV5
	 EhmdsGh9ATIFq8bRqWOpj0SsF6QPaw3NUST3ykC0JqukxKweL6HlSNyiCusD6wAk77my5
	 couY+aBlI/0FKs85GmrdFtbgvjjHTFAwMViNv56RHcoJxd+nUFRAkWdQ6uR9wGrLeKIVR
	 cZAzxbLkverfCz48SD1FOE4Qz6SG34acBwi5Hd6Y8oPJjQhk7W2FbI/eeOJv4kwTBDVy0
	 FPKPUnxLIXYAW2Xv5nB8uTuEf2l7x5ZGmOPoN7usBTll81PxiTNg9GBIU0kJcnA7h9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608258;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=3cfts6Hd7ojRPPN3sFLt51/Y9MMmCPJB6kMgb5pUxgw=;
	b=dGtuX7eduPaFMZI9oAee+E6EE1L+DO38Xmi93zvybTR5rmZLcgODRgeaqn/dhIhv/Gyj
	 43xCycsIp30lwE9YJQbUTIhdI2fOQoQc5jbEyX7JrpKtBGJdSvR+D2WpDgShwLeRYxFA6
	 AjwMF9gLJ1Jw/M2td7i/nYktO+hwrHt1acZ2YKWM2XK58kkWAkP2rSxIjp6Fp53m+dHy7
	 q1m3Zot7tD920KGeta/6LO6iVJuXAEv7ztYFLcnRwTrssBdZ7m/TE7JBtjsnQruDmr+Rb
	 /YnPI6z4b1Oa1jdzJHwr4lAgBUA5axej5nZIHwpS81JtuGjzLB2wU9uqC69uCCu+JAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=u1zq00b9;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3187B606A336
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 15:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3187B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=u1zq00b9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DA94916F3;
	Fri, 18 Dec 2026 07:37:33 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 070CC3F86F;
	Fri, 18 Dec 2026 07:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608256; bh=QJ3fXWethcobR1DPfkQFJaGo6VxGrAaTWemVU5v+Cj0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=u1zq00b9u041/m3HgoBEXvdmYVbr+veZ0yxKxDlTf/oE/RrkXDZTuUlBqEYftI68k
	 kKgiOVnI0nCU3YHNw5AYsewJnGxeOPANLfCnJiS8PoLdfVe4hLq4oSuEAvhbq5MtxR
	 +jCKXHZ4/wPQCIM4C20hlS3hKsV9d2GI1aGLEVWM=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:36:53 +0000
Subject: [PATCH v2 03/10] KVM: selftests: Check VGICv5 IRS PA range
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-kvm-vgicv5-fixes-v2-3-99358ca7fa6b@arm.com>
References: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
In-Reply-To: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

The IRS reset value and the PA range restored by userspace follow
the same KVM address limit. A regression in either path could let
the virtual IRS advertise a wider range than KVM can support.

Derive the expected IRS_IDR0.PA_RANGE from KVM_CAP_ARM_VM_IPA_SIZE
and check the reset value through the IRS register attributes. Try
each field encoding, checking that accepted values read back as
written and that an out-of-range value returns -EINVAL and leaves
IDR0 intact. Restore the original register before the other
attribute checks.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 tools/testing/selftests/kvm/arm64/vgic_v5.c        | 39 ++++++++++++++++++++++
 tools/testing/selftests/kvm/include/arm64/gic_v5.h |  1 +
 2 files changed, 40 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_v5.c b/tools/testing/selftests/kvm/arm64/vgic_v5.c
index 5bf7d99d29147..46af291b231c5 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_v5.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_v5.c
@@ -1099,6 +1099,43 @@ static void test_vgic_v5_nr_irqs_attrs(void)
 
 }
 
+static void test_vgic_v5_irs_pa_range(int gic_fd)
+{
+	static const u8 pa_bits[] = { 32, 36, 40, 42, 44, 48, 52, 56 };
+	unsigned int limit = kvm_check_cap(KVM_CAP_ARM_VM_IPA_SIZE);
+	u64 idr0, val, readback;
+	u32 pa_range = 0;
+	int ret, i;
+
+	for (i = 0; i < ARRAY_SIZE(pa_bits); i++) {
+		if (pa_bits[i] <= limit)
+			pa_range = i;
+	}
+
+	kvm_device_attr_get(gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
+			    GICV5_IRS_IDR0, &idr0);
+	TEST_ASSERT_EQ(FIELD_GET(GICV5_IRS_IDR0_PA_RANGE, idr0), pa_range);
+
+	for (i = 0; i <= FIELD_MAX(GICV5_IRS_IDR0_PA_RANGE); i++) {
+		val = (idr0 & ~GICV5_IRS_IDR0_PA_RANGE) |
+		      FIELD_PREP(GICV5_IRS_IDR0_PA_RANGE, i);
+		ret = __kvm_device_attr_set(gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
+					    GICV5_IRS_IDR0, &val);
+		if (i <= pa_range)
+			TEST_ASSERT(!ret, "IRS rejected PA range %d", i);
+		else
+			TEST_ASSERT(ret && errno == EINVAL,
+				    "IRS accepted unsupported PA range %d", i);
+
+		kvm_device_attr_get(gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
+				    GICV5_IRS_IDR0, &readback);
+		TEST_ASSERT_EQ(readback, i <= pa_range ? val : idr0);
+	}
+
+	kvm_device_attr_set(gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
+			    GICV5_IRS_IDR0, &idr0);
+}
+
 static void test_vgic_v5_irs_regs_attrs(void)
 {
 	struct kvm_vcpu *vcpu;
@@ -1190,6 +1227,8 @@ static void test_vgic_v5_irs_regs_attrs(void)
 				    GICV5_IRS_IDR0, NULL);
 	TEST_ASSERT(ret && errno == EFAULT, "GICv5 IRS_REGS set with bad pointer");
 
+	test_vgic_v5_irs_pa_range(v.gic_fd);
+
 	/* ID restore validation rejects unsupported values. */
 	ret = __kvm_device_attr_get(v.gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
 				    GICV5_IRS_IDR0, &val);
diff --git a/tools/testing/selftests/kvm/include/arm64/gic_v5.h b/tools/testing/selftests/kvm/include/arm64/gic_v5.h
index 2d455515563e0..7f59b4da3aeb2 100644
--- a/tools/testing/selftests/kvm/include/arm64/gic_v5.h
+++ b/tools/testing/selftests/kvm/include/arm64/gic_v5.h
@@ -75,6 +75,7 @@
 #define GICV5_IRS_SWERR_SYNDROMER1	0x03d0
 
 #define GICV5_IRS_IDR0_SETLPI		BIT(9)
+#define GICV5_IRS_IDR0_PA_RANGE		GENMASK(5, 2)
 #define GICV5_IRS_IDR0_INT_DOM		GENMASK(1, 0)
 #define GICV5_IRS_IDR0_INT_DOM_SECURE		0b00
 

-- 
2.34.1

