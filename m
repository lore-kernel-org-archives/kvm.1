Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996728;
	b=Czz5QgscIfq3mPERaIFhXD4t3+f9LHEc5m490NPl/NY4mhtTXOqPg0fvHGKyJr17qP1z
	 y0qF1UipD0e28SlpWViQqUXN5eILvdcmKVf980FE8PiTOo1GN+hRPCyB6hhdLfhrYu/FO
	 om/aCXhygKdA+HnvACXwdQ9N9Ef72ZnvttC2f+Lo2S5c8cEeCYBLR70fPxu/9yLaJ+ueR
	 vpQCCyokoBB019Fl9EP0g6mxmH+IWOqpznTwB1dgc5r+sMi4P+1GCd5BvA1t5099rZPFT
	 r6W0/o9NoTVtsFwqgHxfVMhJA0xER1hs28F2bzH1hOjkAEYC3PsBZJ0VA7EZCpgsbKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996728;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=JMbax0SC+z0BzE2zUJWF1N4v1HVn9IXffBXitSoeSjs=;
	b=YZHuQap9WzJQPn5wFn/Tw79Qx/x3SPTM4GyDTUl9aMcPSaK8NS/YtP0AEJPDl4iK4unB
	 cPUTOxFUtVZGbIp4KUyqtR8w/L43EHPot6hPl9VSsJs7DLZcMFhu2IhjnzO6sv6r3rzBf
	 DD6M/sFHqzY0jdlOzbH7A0lEvlqWeYQzfZUsJQt0Fjq7P4pLgsSl+OHWgeTAtM4ohp+tR
	 YACF1kaf/8dR1sRwbhaeq9tOzoZDKpfwW/ixvSquZuqUX/qux9kvVr3734FcFhpLiOq1f
	 9Bg0L+QLfNXEpJ7DqukND+iWDH9RFA7s7mDl5KUGgb8WoImA5em+SqfHltUAccAcwUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bG+nOAzX;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29023606A689
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 03:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29023606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bG+nOAzX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=JMbax0SC+z0BzE2zUJWF1N4v1HVn9IXffBXitSoeSjs=;
	b=bG+nOAzXiQ99vbdoJj+ayI2tCc65z3eJuszTk270ohnTSDXcPQVzRTSUhxCrFVQuxCgVsVrsn
	aCd8W1tO5zJIQyFGKN7P76+BXR4W07Y8K/nymp1xCV9yigcE9vGbgn3Qd7wTWaI1zZRIfal5Y5+
	vhRQ+9FxTz6oNMkMeCHqp+E=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZD3dqJzKmVL;
	Wed, 23 Dec 2026 11:30:28 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 6AE0240563;
	Wed, 23 Dec 2026 11:32:06 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:04 +0800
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
Subject: [RFC PATCH 56/86] KVM: arm64: pvm: Treat GFNs as young for MMU notifier aging
Date: Wed, 23 Dec 2026 11:29:04 +0800
Message-ID: <20261223032939.2588-57-jiangkunkun@huawei.com>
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

The arm64 aging callbacks use the GFN to find a stage-2 entry. PVM
indexes its shadow tables by guest VA, and several VAs can map the
same GFN. A lookup by GFN can therefore miss accesses through an alias.

Return true from both the age and test-age callbacks for PVM. This
keeps the notifier from reporting a page as idle based on an incomplete
view of its mappings.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/mmu.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index c7a9cd5fc553..f27db40edf50 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2483,6 +2483,12 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 	return ret == -EAGAIN ? 0 : ret;
 }
 
+/* Shadow indices are guest VAs; notifier aging by GFN cannot cover aliases. */
+static bool pvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
+{
+	return true;
+}
+
 static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
 			  struct kvm_s2_fault_result *result)
 {
@@ -3530,8 +3536,8 @@ static const struct kvm_vm_s2_ops kvm_default_vm_s2_ops = {
 static const struct kvm_vm_s2_ops pvm_vm_s2_ops = {
 	.vm_flush_remote_tlbs		= kvm_vm_flush_remote_tlbs,
 	.vm_flush_remote_tlbs_range	= kvm_vm_flush_remote_tlbs_range,
-	.vm_age_gfn			= kvm_vm_age_gfn,
-	.vm_test_age_gfn		= kvm_vm_test_age_gfn,
+	.vm_age_gfn			= pvm_age_gfn,
+	.vm_test_age_gfn		= pvm_age_gfn,
 	.vm_stage2_unmap_range		= kvm_vm_stage2_unmap_range,
 	.vm_mem_abort			= pvm_vm_mem_abort,
 };
