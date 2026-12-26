Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272161;
	b=1wFYwqMCEy1lcDGhu7v8I102RiBJ99r7U5sr+UhqbQWpvqHdHPlxTbPJdVeJb37kKG+S
	 a1S+96Kk5NdtQb0QmTH1TM9SvrK5PSI5YuERj3CM1znoKW7QfAcQDrrFRbhAQApXhvsW3
	 ASK7D5zshtcGXxiRisucV0TvzcU4MwNrIWomc0iRJsi7RO/9V6aE9Jmg/BkBjGX5+w7HI
	 K96mnZ7U4oWkj0JX9ez8uxP/Od+0sOTq59rooHg0OneoImmBw3MaTzJ6LCbkbVNpVJ2Ep
	 Gp3tnHQm9YCIWEH2Ew0SXYqtlQ2Rp0PZVUfyIeHKnbeasDrcxUGBkTkV8G0RxytIhyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272161;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QsmpFWdU5IJ8f5rkOwtwX4eFhae4gLgxOnIDSJ8Xa80=;
	b=wJlNW9766FOz+GCx2UYCT/xUMDRS2nZmzPKSbFhW3WmSXVSAseJVD0XIVx1coBZG3pPQ
	 Pve27jaPRxmG7eRKUy7RXgPuWuT5qBZp9aedRMwj9Qk5fDJnYBwNprAVnoXLuV1MChx2s
	 Dl2hGSmc2baO32ZgmtRKd8JJfuyvOgWTLyIcqexQTjDVAnrBEvO1rfTO8rZZSu8SMjtmd
	 7PP21Y8Cp/VQD6KqXNUkH8NgOyby2+Bom6OgezHd2YURUyuy1yqF5z0JB9t2GcDx560wp
	 BnlWHTbQ3m1yecJ41DzwkzIeJFkiQmsuAstl3T6edA5+KTt/B+uhmi+5rMYLwPJq3rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rkznPTEQ;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90150606A32E;
	Sat, 26 Dec 2026 08:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90150606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=rkznPTEQ
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QsmpFWdU5IJ8f5rkOwtwX4eFhae4gLgxOnIDSJ8Xa80=;
	b=rkznPTEQgfIpmk0rTunMdusRZzC1eWc4mIuY04CTDuQw3K5fSbjcCikudErjfhB/oceZQjBxt
	AFHb4ZZ+qAanOxbnKqjJJFynVCLrp/TGhTcFPiyu1Ut19P5CAHCUHIpdzgqMSigJ7rLrqnlFHm6
	6rScePPZxISwqxIFo7qOq+4=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jxFQw0g9czKm5D;
	Sat, 26 Dec 2026 16:00:56 +0800 (CST)
Received: from kwepemr100010.china.huawei.com (unknown [7.202.195.125])
	by mail.maildlp.com (Postfix) with ESMTPS id F191640586;
	Sat, 26 Dec 2026 16:02:35 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr100010.china.huawei.com
 (7.202.195.125) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 16:02:34 +0800
From: Tian Zheng <zhengtian10@huawei.com>
To: <pbonzini@redhat.com>, <corbet@lwn.net>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <maz@kernel.org>, <oupton@kernel.org>,
	<zhengtian10@huawei.com>
CC: <seanjc@google.com>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<mark.rutland@arm.com>, <fuad.tabba@linux.dev>, <joey.gouly@arm.com>,
	<seiden@linux.ibm.com>, <suzuki.poulose@arm.com>, <yuzenghui@huawei.com>,
	<kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<linuxarm@huawei.com>, <wangzhou1@hisilicon.com>, <yangjinqian1@huawei.com>,
	<caijian18@h-partners.com>, <chenxuebin4@huawei.com>,
	<tangchengchang@huawei.com>, <liuyonglong@huawei.com>,
	<yezhenyu2@huawei.com>, <yubihong@huawei.com>, <leo.bras@arm.com>
Subject: [PATCH v6 11/13] KVM: arm64: Add HDBSS buffer size ioctl for dirty-bitmap mode
Date: Sat, 26 Dec 2026 16:02:21 +0800
Message-ID: <20261226080223.1666764-12-zhengtian10@huawei.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261226080223.1666764-1-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemr100010.china.huawei.com (7.202.195.125)

Add KVM_CAP_ARM_HDBSS_BUFFER_SIZE, letting userspace configure the
per-vCPU HDBSS buffer size in dirty-bitmap mode.  The size is given
in bytes and must be a power of two in [SZ_4K, SZ_2M], a logical
range independent of the kernel page size.  Without configuration
the buffer defaults to one page per vCPU.

The size can be set any time HDBSS is off and takes effect at the
next enable, but while any vCPU still holds a buffer the capability
returns -EBUSY, except that setting the current size is always
allowed.  Dirty-ring mode rejects the capability entirely, as the
size is derived from the ring at vCPU creation.

Signed-off-by: Tian Zheng <zhengtian10@huawei.com>
---
 arch/arm64/kvm/arm.c     | 51 ++++++++++++++++++++++++++++++++++++++++
 include/uapi/linux/kvm.h |  1 +
 2 files changed, 52 insertions(+)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index e3346221457c..839593828fea 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -19,6 +19,7 @@
 #include <linux/kvm.h>
 #include <linux/kvm_irqfd.h>
 #include <linux/irqbypass.h>
+#include <linux/log2.h>
 #include <linux/sched/stat.h>
 #include <linux/psci.h>
 #include <trace/events/kvm.h>
@@ -130,6 +131,17 @@ bool is_kvm_arm_initialised(void)
 	return kvm_arm_initialised;
 }

+static bool kvm_any_vcpu_hdbss_buffer(struct kvm *kvm)
+{
+	struct kvm_vcpu *vcpu;
+	unsigned long i;
+
+	kvm_for_each_vcpu(i, vcpu, kvm)
+		if (READ_ONCE(vcpu->arch.hdbss.hdbss_pg))
+			return true;
+	return false;
+}
+
 int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
 			    struct kvm_enable_cap *cap)
 {
@@ -200,6 +212,37 @@ int kvm_vm_ioctl_enable_cap(struct kvm *kvm,
 		r = 0;
 		set_bit(KVM_ARCH_FLAG_EXIT_SEA, &kvm->arch.flags);
 		break;
+	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE: {
+		u64 size = cap->args[0];
+
+		if (!system_supports_hdbss())
+			break;
+		if (kvm->dirty_ring_size)
+			break;
+		if (size < KVM_ARM_HDBSS_MIN_SIZE ||
+		    size > KVM_ARM_HDBSS_MAX_SIZE)
+			break;
+		if (!is_power_of_2(size))
+			break;
+
+		/*
+		 * kvm->lock guards the size, config_lock serializes
+		 * against the HDBSS arm and VCPU_INIT paths.
+		 */
+		mutex_lock(&kvm->lock);
+		mutex_lock(&kvm->arch.config_lock);
+		if (size != kvm->arch.hdbss_buffer_size &&
+		    kvm_any_vcpu_hdbss_buffer(kvm)) {
+			/* HDBSS is on, or a disable is still freeing. */
+			r = -EBUSY;
+		} else {
+			kvm->arch.hdbss_buffer_size = size;
+			r = 0;
+		}
+		mutex_unlock(&kvm->arch.config_lock);
+		mutex_unlock(&kvm->lock);
+		break;
+	}
 	default:
 		break;
 	}
@@ -518,6 +561,14 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 		else
 			r = KVM_ARM_EAGER_SPLIT_CHUNK_SIZE_DEFAULT;
 		break;
+	case KVM_CAP_ARM_HDBSS_BUFFER_SIZE:
+		if (kvm)
+			r = kvm->arch.hdbss_buffer_size;
+		else if (system_supports_hdbss())
+			r = KVM_ARM_HDBSS_MAX_SIZE;
+		else
+			r = 0;
+		break;
 	case KVM_CAP_ARM_SUPPORTED_BLOCK_SIZES:
 		r = kvm_supported_block_sizes();
 		break;
diff --git a/include/uapi/linux/kvm.h b/include/uapi/linux/kvm.h
index b215aaa50b3c..28d3cfcb72d7 100644
--- a/include/uapi/linux/kvm.h
+++ b/include/uapi/linux/kvm.h
@@ -1005,6 +1005,7 @@ struct kvm_enable_cap {
 #define KVM_CAP_ARM_PMU_V3_STRICT 251
 #define KVM_CAP_GUEST_MEMFD_MEMORY_ATTRIBUTES 252
 #define KVM_CAP_IOEVENTFD_POST_WRITE 253
+#define KVM_CAP_ARM_HDBSS_BUFFER_SIZE 254

 struct kvm_irq_routing_irqchip {
 	__u32 irqchip;
--
2.33.0

