Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996639;
	b=nhCU9Kg/ufGS+6Tc/5dinHCJzWegiO/uQYrRj8wksGRAtVxxK/cR/9ttVftusgXY/vmy
	 M8EhjX9953MrD5M+C7R2lqwC29N6YUzDt3R+zvM6r60Ps/zVvVUo83xAw5iURghW7oIkO
	 d1yhNiZoBaW0xMC0ty4FVvsdRPwTiMFLAqA6oBlfh2eT85sp+H69I31Cv6/yJzO1+WE12
	 gq69FmXHuChTkIJeqGb+E24vDcV3O+s3qxFLV0oscmZf90CrM+M5Eg2l+svB8yB1DX2mN
	 CPlhRQW/7erk4njNb/JjZe7SYiNcOiJUuuCx/XaEUCabmNutPl8lMErsL+XWiww6jmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996639;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=702F9ZHHLLz64ItGlvP9mRnWc+P8Xv6hFbD46HD4k/8=;
	b=YMisHuuLpebja+EAMd8u+Lf+BHccmfTBwg0oXRAM0BSFZ2WVoeBVHKtWv5OZ/w46Ed/f
	 AHCeDV3KzZ7aVZM0ctw362gRkvYheUbAwXhAk/ro0vV/jqeYIEIqG06+/+/2ueTYOKQEI
	 j2aZTDQtN6PlVO1wuhvjpNEhw95F13KCT4Mo1lvXzrr8YoM+9lZmOYsl73xu894SNSvfn
	 luJTsVSMqReoGPXjYzvqQZa+IdI+4iVfCIpjYFI6VNqfJbtJv7P8QQa3mbjUe6SHH3KoQ
	 FvMuATnSJiKhkQco8+fGoriU7sTwa3O2MHiuJ9NLNa8YZLytKvyxlIqYGp0/qIAy4dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XLrtbld2;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28449606A33C
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28449606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XLrtbld2
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=702F9ZHHLLz64ItGlvP9mRnWc+P8Xv6hFbD46HD4k/8=;
	b=XLrtbld212ZW7GtqLTi2yYYw/2YSLl69HT3KwT+64ft0hhrGDbSOS0XF/ZRpsunSrCMcuL5a8
	heDJPeDPbMaomm2yGj0kpezgPGbu0te7fFQ36VcraCVKNkLQxucLmgPGQzTMx6TrnSmtuuqr45N
	zpaIBANrnd6/sBUH818/qXo=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jvHXP6yWTzmVCj;
	Wed, 23 Dec 2026 11:28:53 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 682A440563;
	Wed, 23 Dec 2026 11:30:37 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:35 +0800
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
Subject: [RFC PATCH 15/86] KVM: arm64: pvm: Disable host debug events during guest execution
Date: Wed, 23 Dec 2026 11:28:23 +0800
Message-ID: <20261223032939.2588-16-jiangkunkun@huawei.com>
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

A host breakpoint can match an instruction in a PVM guest. The
guest runs at EL0 with the host's breakpoint and watchpoint
registers still in place.

Save MDSCR_EL1 and run the guest with only TDCC set. This clears MDE
and SS and traps debug communications channel accesses from both guest
modes (DDI0487M.c D24.3.20). Restore the host value on exit.

Skip the EL2 debug setup and the VHE debug register switch.

Co-developed-by: Xiaodong Xie <xiexiaodong16@huawei.com>
Signed-off-by: Xiaodong Xie <xiexiaodong16@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/debug.c                     |  3 +++
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 13 +++++++++++++
 arch/arm64/kvm/hyp/vhe/debug-sr.c          |  6 ++++++
 3 files changed, 22 insertions(+)

diff --git a/arch/arm64/kvm/debug.c b/arch/arm64/kvm/debug.c
index f4d7b12045e8..367e04a2bc9d 100644
--- a/arch/arm64/kvm/debug.c
+++ b/arch/arm64/kvm/debug.c
@@ -79,6 +79,9 @@ void kvm_init_host_debug_data(void)
 	unsigned int pmuver = cpuid_feature_extract_unsigned_field(dfr0,
 								   ID_AA64DFR0_EL1_PMUVer_SHIFT);
 
+	if (is_pvm_mode())
+		return;
+
 	if (pmuv3_implemented(pmuver))
 		*host_data_ptr(nr_event_counters) = FIELD_GET(ARMV8_PMU_PMCR_N,
 							      read_sysreg(pmcr_el0));
diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index a0fa1f475561..14764c2a6320 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -56,6 +56,12 @@ static inline u64 ctxt_midr_el1(struct kvm_cpu_context *ctxt)
 
 static inline void __sysreg_save_common_state(struct kvm_cpu_context *ctxt)
 {
+	if (is_pvm_mode()) {
+		if (!ctxt_is_guest(ctxt))
+			ctxt_sys_reg(ctxt, MDSCR_EL1) = read_sysreg(mdscr_el1);
+		return;
+	}
+
 	*ctxt_mdscr_el1(ctxt)	= read_sysreg(mdscr_el1);
 
 	// POR_EL0 can affect uaccess, so must be saved/restored early.
@@ -199,6 +205,13 @@ static inline void __sysreg_save_el2_return_state(struct kvm_cpu_context *ctxt)
 
 static inline void __sysreg_restore_common_state(struct kvm_cpu_context *ctxt)
 {
+	if (is_pvm_mode()) {
+		/* Both guest modes run at EL0. Keep DCC accesses trapped. */
+		write_sysreg(ctxt_is_guest(ctxt) ? MDSCR_EL1_TDCC :
+			     ctxt_sys_reg(ctxt, MDSCR_EL1), mdscr_el1);
+		return;
+	}
+
 	write_sysreg(*ctxt_mdscr_el1(ctxt),  mdscr_el1);
 
 	// POR_EL0 can affect uaccess, so must be saved/restored early.
diff --git a/arch/arm64/kvm/hyp/vhe/debug-sr.c b/arch/arm64/kvm/hyp/vhe/debug-sr.c
index 0100339b09e0..c310e9ec8574 100644
--- a/arch/arm64/kvm/hyp/vhe/debug-sr.c
+++ b/arch/arm64/kvm/hyp/vhe/debug-sr.c
@@ -12,10 +12,16 @@
 
 void __debug_switch_to_guest(struct kvm_vcpu *vcpu)
 {
+	if (is_pvm_mode())
+		return;
+
 	__debug_switch_to_guest_common(vcpu);
 }
 
 void __debug_switch_to_host(struct kvm_vcpu *vcpu)
 {
+	if (is_pvm_mode())
+		return;
+
 	__debug_switch_to_host_common(vcpu);
 }
