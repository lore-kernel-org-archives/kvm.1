Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996733;
	b=wcpdEA3EkqkQykPmj7prw+UQPnOzjzU4rA41+W0PhaDawhwo9cfvQpFoNv++AOnQ30kF
	 OHjOcxk6+Ee3F//jgcu5RpkSpWT7Q6I6SZnvKOiDnW85puvDcDXSdHtl8u6PFR75DXeKc
	 dBdl/h8+3y54wci7e2wmIigeFLf6KkeKlkT7E8qS7xH1/mJMaQ5vj90QUsm80uFRqVW+K
	 qjmdIjObNjSB0ZVkF/1H/gVykz4vet52OuKlIY1CtE8JXaieMJIqu1vAFIG+a00qBCBUd
	 k1wWPJu+m6FUdVhtEHXqizUlYiyCJFd+EdyQzLWJ35u8datCI/bH5/Tl0wzRSBP+QKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996733;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=hXtMtqjlNLYye56yfAC5z4WQZvxxWLce3T2BnVxqo+0=;
	b=NtoyCe68HUzGPQO+gO8jSTq4kzl2TVPLQ8Tm2Dpm6aDf7zt/NdXVxZ5bI0OSGtofUYnh
	 r5Zmk1nyceykcWrzWbE1xNjftyzUBdhBJgQfIBVO06uWb6PFMcrkTNWY1rBT/ESFA455e
	 Wgp94clnVgShjot9k2+2O2rBrsrnIU5ePJBocdzImp2eQjDe7mi3PZZIVqHK7r+Yl3r44
	 SH3L4pdpy+UurmwRwyRfqwUwhpR8Uy4Isg32pL0MsxLul0258WphOdYoyak2BQZUkNuHh
	 c0Xp2Au+oNgygegiE5VxNa7qszKbX7zUr/zqTiDp0tcWkGJn8oVV/mJb2DDIYGbHQtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="c/sJTOoS";
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9CB606A69D
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A9CB606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=c/sJTOoS
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=hXtMtqjlNLYye56yfAC5z4WQZvxxWLce3T2BnVxqo+0=;
	b=c/sJTOoS/vLKGVY5yiNEzxyt/wZqnbzzGWQNeZvebG6JRNFJ4HqkeDL4boDkhSHwUjM7OYrn2
	fwuf7J5DEJ7Ow5etjZRnEQfZbAS98/dgs9VZCJAfum29rSfH1BBtngqealo/kRWBHnpgHCokYu8
	Jv6shfZc07HYu2CiePzOVAo=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZC2RhgzmVCj;
	Wed, 23 Dec 2026 11:30:27 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id C237B4058F;
	Wed, 23 Dec 2026 11:32:10 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:08 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 58/86] KVM: arm64: pvm: Retry failed instruction fetches through guest memory
Date: Wed, 23 Dec 2026 11:29:06 +0800
Message-ID: <20261223032939.2588-59-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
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
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)

A shadow mapping can disappear between an UNKNOWN trap and the load
of the faulting instruction. The guest mapping may still be valid, so
a failed load alone need not prevent KVM from emulating the instruction.

If hyp could not capture the opcode, walk the guest tables under SRCU
and read the instruction from guest memory. Use the PC as the IPA when
the guest MMU is off.

Retry at the same PC if a memslot is being invalidated. Return
-EFAULT if the walk fails for any other reason, if neither guest
EL0 nor guest EL1 can execute the mapping, or if the instruction
cannot be read.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/handle_exit.c   | 16 ++++++++-----
 arch/arm64/kvm/pvm/exception.c | 41 ++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pvm/pvm.h       |  1 +
 3 files changed, 53 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index 14088eacd68d..5bbc61837b30 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -261,6 +261,7 @@ static int kvm_handle_unknown_ec(struct kvm_vcpu *vcpu)
 static int kvm_handle_unknown(struct kvm_vcpu *vcpu)
 {
 	u32 insn;
+	int ret;
 
 	if (!is_pvm_mode())
 		return kvm_handle_unknown_ec(vcpu);
@@ -270,11 +271,16 @@ static int kvm_handle_unknown(struct kvm_vcpu *vcpu)
 		return 1;
 	}
 
-	if (!vcpu->arch.trapped_insn_valid)
-		return -EFAULT;
-
-	insn = vcpu->arch.trapped_insn;
-	vcpu->arch.trapped_insn_valid = false;
+	if (vcpu->arch.trapped_insn_valid) {
+		insn = vcpu->arch.trapped_insn;
+		vcpu->arch.trapped_insn_valid = false;
+	} else {
+		ret = kvm_pvm_read_guest_insn(vcpu, &insn);
+		if (ret == -EAGAIN)
+			return 1;
+		if (ret)
+			return ret;
+	}
 
 	if (aarch64_insn_is_hvc(insn)) {
 		vcpu->arch.fault.esr_el2 = ESR_ELx_IL |
diff --git a/arch/arm64/kvm/pvm/exception.c b/arch/arm64/kvm/pvm/exception.c
index 7a5877e4eee4..384838be76b5 100644
--- a/arch/arm64/kvm/pvm/exception.c
+++ b/arch/arm64/kvm/pvm/exception.c
@@ -9,9 +9,50 @@
 #include <asm/kvm_asm.h>
 #include <asm/insn.h>
 #include <asm/kvm_emulate.h>
+#include <asm/kvm_mmu.h>
 
 #include <pvm/pvm.h>
 
+#include "mmu.h"
+
+/* Copy an opcode without retaining a translation or page reference. */
+int kvm_pvm_read_guest_insn(struct kvm_vcpu *vcpu, u32 *insn)
+{
+	struct kvm *kvm = vcpu->kvm;
+	struct kvm_s1_trans trans = {};
+	u64 pc = *vcpu_pc(vcpu);
+	__le32 opcode;
+	int idx, ret;
+
+	*insn = 0;
+	if (!IS_ALIGNED(pc, sizeof(opcode)))
+		return -EFAULT;
+
+	idx = srcu_read_lock(&kvm->srcu);
+	if (kvm_pvm_vcpu_mmu_enabled(vcpu)) {
+		ret = kvm_pvm_walk_shadow_s1(vcpu, pc, &trans);
+		if (ret == -EAGAIN)
+			goto out;
+		if (ret || !(trans.px || trans.ux)) {
+			ret = -EFAULT;
+			goto out;
+		}
+	} else {
+		if (pc >= kvm_phys_size(&kvm->arch.mmu)) {
+			ret = -EFAULT;
+			goto out;
+		}
+		trans.output = pc;
+	}
+
+	ret = kvm_pvm_read_guest_page(kvm, trans.output, &opcode, sizeof(opcode));
+	if (!ret)
+		*insn = le32_to_cpu(opcode);
+out:
+	srcu_read_unlock(&kvm->srcu, idx);
+	return ret;
+}
+
 /* The caller classifies MRS/MSR/SYS; supply the missing SYS64 syndrome. */
 int kvm_pvm_emulate_sysreg(struct kvm_vcpu *vcpu, u32 insn)
 {
diff --git a/arch/arm64/kvm/pvm/pvm.h b/arch/arm64/kvm/pvm/pvm.h
index 2a38df3343dc..7862b5eb7efb 100644
--- a/arch/arm64/kvm/pvm/pvm.h
+++ b/arch/arm64/kvm/pvm/pvm.h
@@ -9,6 +9,7 @@
 #include <linux/kvm_host.h>
 
 int kvm_pvm_emulate_sysreg(struct kvm_vcpu *vcpu, u32 insn);
+int kvm_pvm_read_guest_insn(struct kvm_vcpu *vcpu, u32 *insn);
 
 void kvm_pvm_emulate_eret(struct kvm_vcpu *vcpu);
 void kvm_pvm_inject_serror(struct kvm_vcpu *vcpu);
