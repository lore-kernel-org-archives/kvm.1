Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565258;
	b=faNdO0FUSag6bsWWjZFu7C/Uq+rwb84gvCedNCztSSCaZnBGe4NVmPGyhbG0+Tu2Wf5w
	 CLgQ3S7uxV0hH4YqqguGlI2fBcXfmbWvm8r8OI5UA9m55loWvjF9KGNqKxcyYtm8zMXWu
	 ZkYQDG0BrkxUHtcogb9aEUTBLUBHZyt68EnIgY4IGwL2+tmJ27Gguqjb+tfvRDqwBH3LT
	 +VvGA5fX1Dlu4koLKxu8xMk7QEZWC5JacvFexRoqsNoYKv3m/MOM8ahh1IFzHFCHU+U9q
	 O7pxBe59NrlQqw16O+rHBoew7grmWSxMO1PlgxrmT9gLDpTktUfoYrtjAJZQYx0Ux0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565258;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fvFTGEwFTzfuzgl/iPSDf0EbngdwbkYigofHrSEY5T0=;
	b=gM5i6HRyq5gZmPWDqYkcCiHO411RcD4EmGpc/aCpgWd13YnUINzp8LR3IwVgE+WtKhy/
	 TWmIbvv92N9RWXuHNPftn9hj7EaVJDmi0pNIPgI3kaTH4YiWmwfG06t2vaGmbXxrZYVUx
	 +Q2w5UnVlE+XS5cfCL6Zs1hryT0Pgbvx4DfUIwLmOHhmzOXZLhtqqukBucu2A6aqg9Mhj
	 E0Q1yhTnN6hbov5Rz28ypHEWmYCLuFcrDfPtsSNDeopREr/SmYEoe7jryviSruExfG6H+
	 NYmokRfE/aWc77IEimj3mA94LjNlt2xW9rmuO5mM7qDmgEsmumDoNm6/MQciQLxn1bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ozCi1Pw+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D996F606A33E;
	Sun,  6 Dec 2026 13:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D996F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ozCi1Pw+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 98A3A14BF;
	Sun,  6 Dec 2026 05:54:14 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 694433F632;
	Sun,  6 Dec 2026 05:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565257; bh=29UySwpBfViTcbff4Bbwmu67EShRdoTOQC4/2s3kDPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ozCi1Pw+dHpGO79mIQ7dTzarMZeMh69Or7Lm3JpOmeUp6fkBj845F0qEJzpu854np
	 i9M+KwEaolwDEkmOyN8T+2Ia0QfK0Cp88S4TmlldAao1KA1r5U4SXXHvVMaMGNnTvD
	 i79x/2SeXyewdS8i79/J13g9h200OOqPeN2t/ODo=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Ricardo Koller <ricarkol@google.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 01/10] KVM: arm64: Preserve vSGI state when pending queries fail
Date: Sun,  6 Dec 2026 13:53:45 +0000
Message-Id: <20261206135354.1519499-2-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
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

vgic_v4_disable_vsgis() clears irq->hw before reading the pending state
from the GIC. On failure, an uninitialised 'pending' is copied into
pending_latch and the SGI is deactivated anyway.

Switch the SGI to SW only after reading its pending state. On failure,
leave the SGI in HW, drop the lock and reference, and abort the switch.
Because rolling back already-switched SGIs would rely on the same
failing ITS/redistributor operations, mark the VM dead before resuming
the guest.

Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-v4.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
index ed236f083f0d..b4f8e5653bf9 100644
--- a/arch/arm64/kvm/vgic/vgic-v4.c
+++ b/arch/arm64/kvm/vgic/vgic-v4.c
@@ -155,28 +155,28 @@ static void vgic_v4_enable_vsgis(struct kvm_vcpu *vcpu)
 	}
 }
 
-static void vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
+static int vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
 {
-	int i;
+	int i, ret = 0;
 
 	for (i = 0; i < VGIC_NR_SGIS; i++) {
 		struct vgic_irq *irq = vgic_get_vcpu_irq(vcpu, i);
 		struct irq_desc *desc;
 		unsigned long flags;
 		bool pending;
-		int ret;
 
 		raw_spin_lock_irqsave(&irq->irq_lock, flags);
 
 		if (!irq->hw)
 			goto unlock;
 
-		irq->hw = false;
 		ret = irq_get_irqchip_state(irq->host_irq,
 					    IRQCHIP_STATE_PENDING,
 					    &pending);
-		WARN_ON(ret);
+		if (ret)
+			goto unlock;
 
+		irq->hw = false;
 		irq->pending_latch = pending;
 
 		desc = irq_to_desc(irq->host_irq);
@@ -184,7 +184,11 @@ static void vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
 	unlock:
 		raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
 		vgic_put_irq(vcpu->kvm, irq);
+		if (ret)
+			return ret;
 	}
+
+	return 0;
 }
 
 void vgic_v4_configure_vsgis(struct kvm *kvm)
@@ -200,8 +204,11 @@ void vgic_v4_configure_vsgis(struct kvm *kvm)
 	kvm_for_each_vcpu(i, vcpu, kvm) {
 		if (dist->nassgireq)
 			vgic_v4_enable_vsgis(vcpu);
-		else
-			vgic_v4_disable_vsgis(vcpu);
+		else if (vgic_v4_disable_vsgis(vcpu)) {
+			/* There is no way back from a partial switch */
+			kvm_vm_dead(kvm);
+			break;
+		}
 	}
 
 	kvm_arm_resume_guest(kvm);
-- 
2.34.1

