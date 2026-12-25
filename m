Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192087;
	b=Gas/k08TrGn9DzwSNIw05BaDFGg8PXcx2rsbTKfhGJyTzSnTFgSAZX28q0ufzIcuHc21
	 6PfYQq87YH64gGzloRUB/2zXVtVhmBtKQUgnjVHmJ9ZdII8TenUbbkVcWYsRACeqTVIFD
	 4JquXTD4CrT2Yc55E5kvBEOn39BfOhGyuhUCwW6Q4oo3t8X29B6H/vgxYHleiTTw46CyV
	 wM3xgX6KvxzbrCFRxVe7DJvu2U9bZWdjwY1mCoZ4Xc2hPZjN7ZFtT5saqe1XCWVUGRlQR
	 8W2VyTUs8J4E7a5EDBpgB0q5WDi9zESv2PAoyG+JZdrYsCB7iOWV67WsRa/6YOEjNJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192087;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=8uN489WPgvBxL8xg+AnPnf5aVlNypIm5aBPoQVY27Pg=;
	b=zdZRu4HI6rr/O6nlGLJLB7cKajxgOLGjhTZOYrUIt6U2tqOlONsa9WWMRdHoOFRC3piP
	 F04A2BXq/+2IiXUYlwZbxmsXZ4FYP685eaVuHh4ys0yFAoUwTq7DVZzsZ6bqvHZsNq2b2
	 uyBLaYDArqBqcKon4lzh3FHajWSAZApwuoL1dNoI6gq5l0xBTjMwghqKgL75OVfjoGqIT
	 hmhal5X4GnqpmCTRDNGp4ct2P5oZRZLrr2Db2W+OJveG8l3Q5W525N+GhzUsfwnlbd4kS
	 jsHDw8PIIFietTS+kAepSk5cobeiESaqu/FJUwuYEQg+RwE6nfdQCqRdf/TYwcy6KgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=mxadZuki;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500AF606A320;
	Fri, 25 Dec 2026 09:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 500AF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=mxadZuki
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=8uN489WPgvBxL8xg+AnPnf5aVlNypIm5aBPoQVY27Pg=; b=mxadZukiAQTM7ZDJ6pPauvyIA3
	um/LufWUlCSEJJ8qsyUqnpblhoHBHOJgJzrJvrmS4OXXshPeNCC34nM91HTSJW8Lu0TpgGp19JSuW
	kZnOAor3WzrddlpF7L3K+WL5KyDpUZFpNKaIzQ6o/YSbGFGaWjbkVnkh/uD3zD4R2BCcT3wJ/80Nw
	FmlCTMI2Ilh9EW0GQmlwmkj5KNhemjFh+DZnlciKNXDMD804RAbUSI5lWsQq15+0Tz+AfjeOT9L3m
	lZwncFL40I8wo1ncQHz4j0tG4/46/Irm1lONrULfUztDOFlp1W8Mwt4YtKuBPxAcajpR8fbnAAXWn
	n5mM1gOA==;
Received: from mailer.gwdg.de ([134.76.10.26]:48942)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1u7-009asm-2a;
	Fri, 25 Dec 2026 10:48:03 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1u7-00000000MMQ-37iy;
	Fri, 25 Dec 2026 10:48:03 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 25 Dec
 2026 10:48:03 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <shuah@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 2/3] KVM: nVMX: Track a full PML buffer in the page fault, not in the vCPU
Date: Fri, 25 Dec 2026 10:47:50 +0100
Message-ID: <20261225094751.4022948-3-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225094751.4022948-1-amirmohammad.eftekhar@cispa.de>
References: <20261225094751.4022948-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-FMZ-05.um.gwdg.de (10.108.142.64) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Pass the information that L1's PML buffer is full along with the rest of
the page fault, instead of storing it in the vCPU.  The flag in the vCPU is
reset only when the fault is injected into L1, but not all users of the
page walker do that:

 - emulator_cmpxchg_emulated() ignores the fault and falls back to a plain
   write, which translates the address again.  The second walk finds the
   flag still set, and the WARN in nested_vmx_write_pml_buffer() fires.  L2
   can trigger it with a locked instruction on emulated MMIO.

 - load_pdptrs() and KVM_TRANSLATE drop the fault for good, i.e. leave the
   flag set.  The next EPT Violation that KVM reflects to L1 is then
   reported as PML-full, even if L1 has stopped using PML by then.

Remove the WARN along with the flag, there's nothing left to go stale.

Fixes: c5f983f6e845 ("nVMX: Implement emulated Page Modification Logging")
Cc: stable@vger.kernel.org
---
 arch/x86/kvm/kvm_emulate.h     |  1 +
 arch/x86/kvm/mmu/paging_tmpl.h |  6 +++++-
 arch/x86/kvm/vmx/nested.c      | 11 ++---------
 arch/x86/kvm/vmx/vmx.h         |  1 -
 4 files changed, 8 insertions(+), 11 deletions(-)

diff --git a/arch/x86/kvm/kvm_emulate.h b/arch/x86/kvm/kvm_emulate.h
index c4bd50a28e8a7..ba1e913f24750 100644
--- a/arch/x86/kvm/kvm_emulate.h
+++ b/arch/x86/kvm/kvm_emulate.h
@@ -24,6 +24,7 @@ struct x86_exception {
 	bool error_code_valid;
 	u64 error_code;
 	bool nested_page_fault;
+	bool nested_pml_full;
 	union {
 		u64 address; /* cr2 or nested page fault gpa */
 		unsigned long dr6;
diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmpl.h
index 939a10fc11107..1afe048da6521 100644
--- a/arch/x86/kvm/mmu/paging_tmpl.h
+++ b/arch/x86/kvm/mmu/paging_tmpl.h
@@ -235,8 +235,10 @@ static int FNAME(update_accessed_dirty_bits)(struct kvm_vcpu *vcpu,
 				!(pte & PT_GUEST_DIRTY_MASK)) {
 			trace_kvm_mmu_set_dirty_bit(table_gfn, index, sizeof(pte));
 #if PTTYPE == PTTYPE_EPT
-			if (kvm_nested_call(write_log_dirty)(vcpu, addr))
+			if (kvm_nested_call(write_log_dirty)(vcpu, addr)) {
+				walker->fault.nested_pml_full = true;
 				return -EINVAL;
+			}
 #endif
 			pte |= PT_GUEST_DIRTY_MASK;
 		}
@@ -347,6 +349,8 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 	might_sleep();
 
 	trace_kvm_mmu_pagetable_walk(addr, access);
+
+	walker->fault.nested_pml_full = false;
 retry_walk:
 	walker->level = w->cpu_role.base.level;
 	pte           = kvm_mmu_get_guest_pgd(vcpu, w);
diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index 05a2272ebc523..49fdf3a018d88 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -432,9 +432,8 @@ static void nested_ept_inject_page_fault(struct kvm_vcpu *vcpu,
 	unsigned long exit_qualification;
 	u32 vm_exit_reason;
 
-	if (vmx->nested.pml_full) {
+	if (fault->nested_pml_full) {
 		vm_exit_reason = EXIT_REASON_PML_FULL;
-		vmx->nested.pml_full = false;
 
 		/*
 		 * If the fault came from hardware, the VM-Exit from L2 must
@@ -3509,15 +3508,11 @@ static bool vmx_get_nested_state_pages(struct kvm_vcpu *vcpu)
 static int nested_vmx_write_pml_buffer(struct kvm_vcpu *vcpu, gpa_t gpa)
 {
 	struct vmcs12 *vmcs12;
-	struct vcpu_vmx *vmx = to_vmx(vcpu);
 	gpa_t dst;
 
 	if (WARN_ON_ONCE(!is_guest_mode(vcpu)))
 		return 0;
 
-	if (WARN_ON_ONCE(vmx->nested.pml_full))
-		return 1;
-
 	/*
 	 * Check if PML is enabled for the nested guest. Whether eptp bit 6 is
 	 * set is already checked as part of A/D emulation.
@@ -3526,10 +3521,8 @@ static int nested_vmx_write_pml_buffer(struct kvm_vcpu *vcpu, gpa_t gpa)
 	if (!nested_cpu_has_pml(vmcs12))
 		return 0;
 
-	if (vmcs12->guest_pml_index >= PML_LOG_NR_ENTRIES) {
-		vmx->nested.pml_full = true;
+	if (vmcs12->guest_pml_index >= PML_LOG_NR_ENTRIES)
 		return 1;
-	}
 
 	gpa &= ~0xFFFull;
 	dst = vmcs12->pml_address + sizeof(u64) * vmcs12->guest_pml_index;
diff --git a/arch/x86/kvm/vmx/vmx.h b/arch/x86/kvm/vmx/vmx.h
index 144ccf31be619..a3f35b8802174 100644
--- a/arch/x86/kvm/vmx/vmx.h
+++ b/arch/x86/kvm/vmx/vmx.h
@@ -74,7 +74,6 @@ struct nested_vmx {
 	/* Has the level1 guest done vmxon? */
 	bool vmxon;
 	gpa_t vmxon_ptr;
-	bool pml_full;
 
 	/* The guest-physical address of the current VMCS L1 keeps for L2 */
 	gpa_t current_vmptr;
-- 
2.34.1

