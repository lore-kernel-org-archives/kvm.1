Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611715;
	b=LAPOiGPPoqg6BvJUa7aH4a4Oe4q8NfuguqceTUpvfflx1VwfXdoWy2MrlXVnUn76CwaG
	 uJYdiGxrlbJan36lq/ajx1Pz989p9GLlPaTU333URRIRJqjZDlR/bSxaq3z8lP+zeqonX
	 ZRusHU77ta1gqjiykuQ5ReC8ItJyZfJQzmE8EO6iAWQPry4Y3fU+4oIhomaG1QDVLrdGa
	 mc0MFCPDBSNO1ZLmFv6aHdCX6lUME7ZN72uoug03UoUcc3iEw00gYgCg9cOOYm0RSWd+y
	 tWZyHzmveVPwXk9vqrM31Rf9lPdqBZiHpjCIEwI4ZnJOnuXTrUbwCoZvNfPTMwLVQoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2j5Do26yGVfvSdpD6ldPfStj1VnrYl2Jr9eQrdBU+6U=;
	b=BmDs8YrypKH7Uy8i8S+Eg0vpmd68Ll/SlqvGaRtoW15946t6iVUmNiu8ntSF2etjpcjP
	 SvmtuS5h9W/NdLXkJAAUXYrSmX7FQr/bNWnN7LRmRbrhiKq1xWfmSCfUcEAxtTBBXC7U2
	 oz9sDAU5+G7OsCd1gnne9cv59qSXul6zusOlIAp8e19TLggm7Xg8Ks0nuwA8MT6BdH8vA
	 2xha1qLrzneWvrGeq7cEuIIby1aNrqgFscG2hsXsh8C9d+kQl/rkv4rQDlD1Y36gLvu0i
	 RNM77QJ+n3amW7n+xhPxFiwTfckvHmM76qC4rOFFk9q+TXJKan2Doz4IXfL63lry76w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xr01x2no;
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6977A606A682
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 16:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6977A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xr01x2no
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce1bc87b94aso439968a12.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 08:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611714; x=1798216514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2j5Do26yGVfvSdpD6ldPfStj1VnrYl2Jr9eQrdBU+6U=;
        b=xr01x2nogu/hYNj4Ap4cDI/gxY/F52eOVH66vA/cA7490MiVbC+d7q/FPqMVMh6hf5
         /Q5aR6e5+RbW7SAq+2G8p7tL+mGs7zO9Fg6CwEamxBjyn7HEkVugkggpPVUVqtJvui9B
         wrITP/lSmBER4eGiQwNQjwjbpNd79FmIKCkG/6zzUI9vkAOJkggEr50WbZnfMWfrurHy
         DpIkL0yaOHM3oVh0IjSJQJW5eoj4smsdtFfWFPcLpbZ4EoHWzTOT5dZBKkXoBghHQ+uq
         ren8mCkooqPtjbQV556/dT99U2pKyJ+8iGAJVH5k6Om9A9qE8G09/tq+U99srzmlRyje
         6pEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611714; x=1798216514;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2j5Do26yGVfvSdpD6ldPfStj1VnrYl2Jr9eQrdBU+6U=;
        b=UP6now5i3g49ZsyQNM/cbZCDLncOt8IIAD0jnCDTmrzshCfuijnTbq11P0NnQlLQIZ
         2hAWVHsYikfwdtrEaxwXXxOUpfDwITw00PgvtLYDId+BWR95KPVbkCJ67M4aODsPFjLf
         mxp8z/nanpb9F6js6xz2RGZqgt9oUX/AIkUUF/MgXmWjrQh+hp7va79V/l6V/veYKBeK
         q63fGzZVW6kEYK7MVMnZqaduqF6PylQ7yBM2NOF6cEfjJC18sJIA0H6i1vR6NKUITExE
         yhNeo4l5oiNrLcU/PtaL/yh9C2EDKg3Po9m6x7ii46ahi/aurgKcMTWY/723dE2f/9gI
         fSoQ==
X-Forwarded-Encrypted: i=1; AL+hErEZl9ZtBwCfkhVuGEqRer53gtGP+FU+zNcdPhVTHp/cEWRaaxcNoSpfgKkW5nkgzoWC0OM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmG77xPfAg2DwIl6UlQ0V1qvG+cu3+xB0D3uhZNG1Mm7T8GN7S
	pL0ivJS/CByIocqH5yNP9KehszAUgcsKhDVTHbcZSsHFG24LJOknMY/O
X-Gm-Gg: AZFdTZfyxc0S9CnB6YXJBSpdznPzFhMEFHSm2zeSQWN1xHkGq9Pf/pKeHqlyhxQZbhy
	h8OZOJe5vV8IyXUEMZBbfnQMzDNxTlFroCTfDlrpqQ+pndtxovh2b7mv54cX3wvswafMZleyq+F
	5Ept9AvqO2p+h9PKc0K3OXiOBLj5h9a2V9xaMvQR/dtxNHa8E/EQXm/V8iBSjL7FgVr+Ui0Nfdd
	ETQs1v9U8IXL7D6ebflOuLJ9ThFc/cjF88JDpdA/NnxeANR5sGvsADpIrZmGMohYBdTCSgIxP5l
	BH6INrkbIF9i1zxxe2bA9WZQgAPu2PsBC0ZrmpperZwNZfyemPM/ll2H/86k+o3EEhVxvqQd7wO
	3DiLwOa1+wWFubP9TdmZbNXz1kOWtak9kXT2UFESpOtiwbqHI6v3BYYSEWVyepDFUYYI0gAuolJ
	bRrZMOGMBH2OK3N7+CjcNxkuqLMR6qIdZJiMJgatyC6DVzpmi3duwGFqDBWEi42HK6RxJnhbeRp
	wHbItKkLxQGkd3flns9KPLGTdOpgWSMmYSGuH88mvHDiWvnypxmxN7/lUeqFPL4cR1cW4O/+Qlz
	drC9A8nddLyF39jPTe+ft4rdzkFRFfLIloAXdY4kOlzo+50p4TcQvgzAmR1YcsBTG2k+4YhXKvC
	kKeLpxg==
X-Received: by 2002:a05:6a00:4c19:b0:8e3:f2bf:2fb9 with SMTP id d2e1a72fcca58-8f21180663dmr4952037b3a.29.1797611713718;
        Fri, 18 Dec 2026 08:35:13 -0800 (PST)
Received: from localhost.localdomain ([85.211.179.18])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c9f7sm11549807b3a.7.2026.12.18.08.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:35:13 -0800 (PST)
From: nanx95726@gmail.com
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkuznets@redhat.com
Subject: [PATCH] KVM: x86/mmu: Wait for lockless SPTE walkers before freeing shadow pages
Date: Sat, 19 Dec 2026 00:35:05 +0800
Message-ID: <20261218163505.93385-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Hang Nan <nanx95726@gmail.com>

Wait for vCPUs to leave guest mode, which includes lockless shadow page
table walkers in READING_SHADOW_PAGE_TABLES, before freeing zapped
shadow pages when an arch remote TLB flush is installed and the MMU may
use lockless walks.

kvm_mmu_commit_zap_page() relies on kvm_flush_remote_tlbs() to publish
its page table modifications and wait for all vCPUs that were walking
shadow page tables locklessly before it frees the zapped shadow pages.
On x86, kvm_flush_remote_tlbs() skips the KVM_REQ_TLB_FLUSH request and
its wait whenever kvm_arch_flush_remote_tlbs() returns success, i.e.
whenever kvm_x86_ops.flush_remote_tlbs() reports that it performed the
TLB invalidation.

The Hyper-V guest-mapping flush used by vmx when KVM runs as a Hyper-V
L1 guest with nested virtualization (HV_X64_NESTED_GUEST_MAPPING_FLUSH,
bit 18 of ms_hyperv.nested_features) is such a callback.  It invalidates
TLB entries via a hypercall, but it does not synchronize with vCPUs in
READING_SHADOW_PAGE_TABLES.  Consequently another vCPU can still be in
shadow_page_table_clear_flood() and dereference a kvm_mmu_page through
sptep_to_sp() after kvm_mmu_track_write() zapped and freed that shadow
page.  The lockless walker then writes to sp->write_flooding_count in
the freed kvm_mmu_page_header (a 4-byte write at offset 0x4c of a
184-byte slab object), i.e. a use-after-free.

Fix this by waiting via KVM_REQ_OUTSIDE_GUEST_MODE after
kvm_flush_remote_tlbs() when kvm_x86_ops.flush_remote_tlbs is installed
and kvm_mmu_may_use_lockless_walk() is true.  Check the pointer at
runtime so that any future arch TLB flush implementation gets the same
treatment, and unguard the kvm_x86_ops fields from CONFIG_HYPERV so the
check compiles and stays NULL when Hyper-V support is disabled.
KVM_REQ_OUTSIDE_GUEST_MODE has KVM_REQUEST_WAIT and no action, so it
only provides the missing synchronization without requesting a redundant
TLB flush, and it is a no-op when the generic KVM_REQ_TLB_FLUSH request
already waited.  Setups with direct TDP and no indirect shadow pages are
not affected.

Fixes: b08660e59dbd ("KVM: x86: Add tlb remote flush callback in kvm_x86_ops.")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 arch/x86/include/asm/kvm_host.h |  2 --
 arch/x86/kvm/mmu/mmu.c          | 14 ++++++++++++++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
index 0d94634..12b30eb 100644
--- a/arch/x86/include/asm/kvm_host.h
+++ b/arch/x86/include/asm/kvm_host.h
@@ -1568,11 +1568,9 @@ struct kvm_x86_ops {
 
 	void (*flush_tlb_all)(struct kvm_vcpu *vcpu);
 	void (*flush_tlb_current)(struct kvm_vcpu *vcpu);
-#if IS_ENABLED(CONFIG_HYPERV)
 	int  (*flush_remote_tlbs)(struct kvm *kvm);
 	int  (*flush_remote_tlbs_range)(struct kvm *kvm, gfn_t gfn,
 					gfn_t nr_pages);
-#endif
 
 	/*
 	 * Flush any TLB entries associated with the given GVA.
diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 2571dae..f3a067a 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -569,6 +569,16 @@ static inline bool is_tdp_mmu_active(struct kvm_vcpu *vcpu)
 	return tdp_mmu_enabled && vcpu->arch.mmu->root_role.direct;
 }
 
+/*
+ * Return true if the MMU can use vCPU-based lockless SPTE walks: all walks
+ * when the TDP MMU is disabled, plus indirect shadow roots such as nested
+ * TDP's guest_mmu.
+ */
+static bool kvm_mmu_may_use_lockless_walk(struct kvm *kvm)
+{
+	return !tdp_mmu_enabled || kvm_shadow_root_allocated(kvm);
+}
+
 static void walk_shadow_page_lockless_begin(struct kvm_vcpu *vcpu)
 {
 	if (is_tdp_mmu_active(vcpu)) {
@@ -2891,6 +2901,10 @@ static void kvm_mmu_commit_zap_page(struct kvm *kvm,
 	 */
 	kvm_flush_remote_tlbs(kvm);
 
+	/* Wait for lockless SPTE walkers, as arch TLB flushes don't. */
+	if (kvm_x86_ops.flush_remote_tlbs && kvm_mmu_may_use_lockless_walk(kvm))
+		kvm_make_all_cpus_request(kvm, KVM_REQ_OUTSIDE_GUEST_MODE);
+
 	list_for_each_entry_safe(sp, nsp, invalid_list, link) {
 		WARN_ON_ONCE(!sp->role.invalid || sp->root_count);
 		kvm_mmu_free_shadow_page(sp);
-- 
2.56.1

