Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507566;
	b=T/yVY4uPAo6FXUBDowFPl4Izf0sEqyNI8T4GW1WCH8R5q0Sv8hBml4K9ka3m3xfZfaXe
	 oXzbjteAKwBB/+qNtr1vwUNJQU7pGgPh+UJ/SbPJehYR6IYemwynHMtFLSacm495imNit
	 gJePLQeSoO/uz6eGt13AwYbTYPPRgqmQDd9GvvtSfUG9iEEfflhLgm4jeMatmR1uUQQCb
	 PPxrBYXkdI358/m1PqAbyRAfo6cEHye34ydnWkk9R8y/UFLlOvev7EaSeb26TZhOkx3HR
	 QgvW5BEszOWTwLx4dpBXi1SxRSEXqc6b4/hy5Gj4Xuj69VCc5B0btQTgetDYo81hRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507566;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ucbkTwrNcDeBaM2zso/4aYHBHixdj/4GAHhBo21BBh8=;
	b=28twCvRwgpiiqqV32j7BgO232bWfD5cYxy6+Z0rbu5xHLe4cqAyxBXBGcn1oL1kdLTEm
	 KuEQYOs+DR2axfXq19gW+CfFeyI3yj4QlJ39g1x7JD3lcZqRjxNZZSe32Boopu8cYyZQa
	 vOCqcZDnd4v8zLoTXq5Ch19R92nqKyIm1/L3QFRKP2WrN4kwuZIZw61Mza/LGFNM1OAYB
	 04+q7gE4DeE3tZeSy8shJwdhgPnlzB4ayP0WvuQycU1quASRVi5CrUCVLIEwN2LQzbV8Y
	 Tqo59RXVFIPfDpVvc+bed+MzW5ihFnRTjp5C0eI24jczaxjUbxBs22VvVCMSU1IZc7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=O25m6hFO;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B88A1606A32E
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 11:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88A1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=O25m6hFO
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 83B001A25;
	Thu, 17 Dec 2026 03:39:22 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D3B823F86F;
	Thu, 17 Dec 2026 03:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507565; bh=BvLYO9dqJUl4/HsYdVCz0gBnnZK8IoKJUptDLDoKnBc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=O25m6hFOnv3r3Wq+sFdyTqeB1qyXs54jqRtqVMnKnhqWmpYWOgzKIL6D4jJYXAdbj
	 D75vDTb2Ei2iO7IQ4kNCZIDZyiYecpCwVc1con+xWGxhft8gtSKb+ertVzzJAQ4heP
	 BV1zUyv3/OIe71FbOjxHJHEJ6WLjttkGFRkJOIic=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Thu, 17 Dec 2026 11:38:36 +0000
Subject: [PATCH 09/10] KVM: arm64: vgic-v5: Report irqfd resampling as
 unsupported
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
Message-Id: <20261217-kvm-vgicv5-fixes-v1-9-4e187e919e8f@arm.com>
References: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
In-Reply-To: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

KVM advertises KVM_CAP_IRQFD_RESAMPLE for VGICv5 VMs. With GICv5,
hardware handles guest interrupt deactivation and there is no
maintenance interrupt to notify KVM. KVM therefore can't deassert
the resampled interrupt and signal the resamplefd, even though
userspace was told it could use this path.

Set no_irqfd_resample at the end of successful VGICv5 creation
and use it to answer the VM capability query. Userspace can then
choose an interrupt path as soon as KVM_CREATE_DEVICE succeeds,
before it initialises the VGIC.

Fixes: 9b7aa05533f1b ("KVM: arm64: gic-v5: Probe for GICv5 device")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 arch/arm64/kvm/arm.c            | 4 +++-
 arch/arm64/kvm/vgic/vgic-init.c | 3 +++
 include/kvm/arm_vgic.h          | 1 +
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 6db64bf201feb..5aee0280561a1 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -410,6 +410,9 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_IRQCHIP:
 		r = vgic_present;
 		break;
+	case KVM_CAP_IRQFD_RESAMPLE:
+		r = !kvm || !kvm->arch.vgic.no_irqfd_resample;
+		break;
 	case KVM_CAP_IOEVENTFD:
 	case KVM_CAP_USER_MEMORY:
 	case KVM_CAP_DESTROY_MEMORY_REGION_WORKS:
@@ -427,7 +430,6 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_VCPU_ATTRIBUTES:
 	case KVM_CAP_PTP_KVM:
 	case KVM_CAP_ARM_SYSTEM_SUSPEND:
-	case KVM_CAP_IRQFD_RESAMPLE:
 	case KVM_CAP_COUNTER_OFFSET:
 	case KVM_CAP_ARM_WRITABLE_IMP_ID_REGS:
 	case KVM_CAP_ARM_SEA_TO_USER:
diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b7420..0ae1ed7cd210f 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -217,6 +217,9 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
 		 * time they will be correct.
 		 */
 		kvm_timer_init_vm(kvm);
+
+		/* VGICv5 doesn't notify KVM when an interrupt is deactivated. */
+		kvm->arch.vgic.no_irqfd_resample = true;
 	}
 
 	goto out_unlock;
diff --git a/include/kvm/arm_vgic.h b/include/kvm/arm_vgic.h
index 02921824b005c..9008a7dd0b9c1 100644
--- a/include/kvm/arm_vgic.h
+++ b/include/kvm/arm_vgic.h
@@ -459,6 +459,7 @@ struct vgic_dist {
 
 	/* Do injected MSIs require an additional device ID? */
 	bool			msis_require_devid;
+	bool			no_irqfd_resample;
 
 	int			nr_spis;
 

-- 
2.34.1

