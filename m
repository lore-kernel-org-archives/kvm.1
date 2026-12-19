Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696523;
	b=qAutCnM/nYnOZiyJtjYoDdqcen4EgrZFPCrKr2nORO6L4MUIbvrJ7uPCBPsC6CNU2doW
	 +p0m9argiLAiMapsXCu7+3mhl6Ehwg6oyjsIfMhHUcJPJV6u65RhiLk6YKambToWzqjXj
	 WjWYCY///d6Ml8IZglzt5fyVfa67C9jGLvCk76iiiCGCT7fJzfe0fHc1VtWyokw47fi0n
	 DxTwv+DW9n9J9ELkc3GVkcPomH8PdkC9c1EO/MQO/+JmWyJldA+DYkImLx7B9z9gC4DEp
	 7Eof+qpunthgRRAoClvZcm/AH1s6LHlR2Uv9C5lOa17Eyy/8Xu1OTBUn5EQZJLg1Jag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696523;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=IXb8v3dO37SBdEicIyBANi8UeYquNFzoNNYdm5U9lNk=;
	b=ZyQOfaBk5hgbdJ6tzyxm4LTDY9Fg1qpqsW6jMbJstUMfG4eFeo7D2a5PlpWFB3mcm4X8
	 SplzRnXJxFDGLZGZ26OlcAWVFkS1iiH5S3ciWcVmOxPs5MbEl+951vzTkNAd58OC4hrPO
	 iS25aOEMoa9ghtNF4+GVozYqd5EAMHtDfgKnuBpccg7QZgONVjFUywuFiDDNZTTOYHkgh
	 BKU9miwTh6pT6aadY+OMlD4f2syK0Rrgpvz+sGrSAJ/G4bVzqoeMZYnIpU7jLn0Aih1D0
	 ouMYBrqCh5demKZnh8egaAr74WB6OEpLWprrR9CNjdM5CZrCXOKC4VgyVCUimly8tsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Ad1IU3Tr;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A506606A32F;
	Sat, 19 Dec 2026 16:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A506606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Ad1IU3Tr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=IXb8v3dO37SBdEicIyBANi8UeYquNFzoNNYdm5U9lNk=; b=Ad1IU3TrKbGRzsmlZvFRrJu9eF
	ZwrnQZqBuKum0FI0F4SmVSFY6LIl1vHw8fi+iuthldElxsAIzUQtdd3A+IBG8D6A7rIO9ysHAheJ0
	/BZ1NUBzB6jD8AtIIhXchfPulyG/n9sggNBhLj5kDqUzl44iQTylOFTOVmoSbBYKywRvhjIJQFzMw
	EbtD060NTJbwD7AaeNNTWdsFCII8WYrfjIqaYaDZuBOAgbFBYkLJoWdJI/kxRg8YbJKqb3YUKYFLV
	xO++OF5LvFAxO+EMXHcs4D0ifPkD+UrGDWZ1ZEROtHxSdPCo2SJIOQGpUIG5ZTmQvMbAGT+N4w9Ua
	Dv2sJ3HQ==;
Received: from mailer.gwdg.de ([134.76.10.26]:42047)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewz8-007ZQz-2u;
	Sat, 19 Dec 2026 17:08:38 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewz8-000000007X1-3Wgr;
	Sat, 19 Dec 2026 17:08:38 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Sat, 19 Dec
 2026 17:08:38 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <pawan.kumar.gupta@linux.intel.com>,
	<amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>
Subject: [PATCH] KVM: x86/mmu: Track host MMIO mappings VM-wide for shadow MMU roots
Date: Sat, 19 Dec 2026 17:08:28 +0100
Message-ID: <20261219160828.4102526-1-amirmohammad.eftekhar@cispa.de>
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
Content-Type: text/plain
X-ClientProxiedBy: MBX19-SUB-03.um.gwdg.de (10.108.142.68) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

To decide whether a VM-Enter needs the MMIO Stale Data VERW, KVM looks
at has_mapped_host_mmio of the current root, which gets set on whatever
root is active when a host MMIO SPTE is installed.  That's fine for TDP
MMU roots, which never share page tables.  It isn't for the shadow MMU
(nested TDP and legacy shadow paging), where shadow pages are found by
gfn+role and linked into every root that walks to them.  A root that
links an existing child page that already maps host MMIO can reach that
MMIO without ever installing an MMIO SPTE itself, and the flag isn't
propagated when the child is linked.  VM-Enters on that root then skip
the VERW even though the guest can access host MMIO.

E.g. with nested EPT, if L1 uses two EPTPs whose PML4s point at the same
lower-level tables, and L2 touches a passthrough BAR through the first
one, L2 entries on the second EPTP skip the VERW.  With EPTP switching,
L2 can even set this up by itself via VMFUNC.  With shadow paging, all
guest CR3s share the kernel half of the tables.

Track host MMIO VM-wide for shadow MMU roots, like KVM already does for
"special" roots.  Shadow MMU roots are uncommon where performance
matters, and TDP MMU roots keep the per-root tracking.

Fixes: 83ebe7157483 ("KVM: VMX: Apply MMIO Stale Data mitigation if KVM maps MMIO into the guest")
Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
This is the second hole in the MMIO Stale Data clear on VM-Enter, next to
the one in "KVM: VMX: Don't disable FB_CLEAR when doing the MMIO Stale
Data VERW", which I posted on 2026-11-24.  On hosts where both apply,
L0->L2 entries don't get an effective fill buffer clear until both are
fixed.

None of my machines are affected by MMIO Stale Data, so I tested this in
a VM whose L1 sees itself as affected by MMIO Stale Data only.  With
nested EPT (L1 switching EPTPs via VMRESUME, and L2 via VMFUNC) and with
ept=0, KVM skipped the VERW for a root that reaches a passthrough BAR
through shared shadow pages.  With the patch it always does the VERW.  I
haven't measured an actual leak on affected hardware.  The patch is
against kvm-x86/next 692aec42b449 and applies to mainline too.

 arch/x86/kvm/mmu/spte.c |    2 +-
 arch/x86/kvm/mmu/spte.h |   16 +++++++++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/mmu/spte.c b/arch/x86/kvm/mmu/spte.c
index 5fc27e9733b3..a8c4d93c8dad 100644
--- a/arch/x86/kvm/mmu/spte.c
+++ b/arch/x86/kvm/mmu/spte.c
@@ -144,7 +144,7 @@ static void kvm_track_host_mmio_mapping(struct kvm_vcpu *vcpu)
 {
 	struct kvm_mmu_page *root = root_to_sp(vcpu->arch.mmu->root.hpa);
 
-	if (root)
+	if (kvm_mmu_root_tracks_host_mmio(root))
 		WRITE_ONCE(root->has_mapped_host_mmio, true);
 	else
 		WRITE_ONCE(vcpu->kvm->arch.has_mapped_host_mmio, true);
diff --git a/arch/x86/kvm/mmu/spte.h b/arch/x86/kvm/mmu/spte.h
index e730717824b3..d656ff46b13e 100644
--- a/arch/x86/kvm/mmu/spte.h
+++ b/arch/x86/kvm/mmu/spte.h
@@ -292,11 +292,25 @@ static inline bool is_mirror_sptep(tdp_ptep_t sptep)
 	return is_mirror_sp(sptep_to_sp(rcu_dereference(sptep)));
 }
 
+/*
+ * Host MMIO mappings are tracked per root only for TDP MMU roots, whose page
+ * tables are never shared with other roots.  Shadow MMU page tables (legacy
+ * shadow paging, nested TDP) are looked up by gfn+role and linked into every
+ * root that walks to them, i.e. a root can reach a host MMIO SPTE that was
+ * created while a different root was active, and nothing propagates the
+ * per-root flag when an existing child is linked.  Track host MMIO VM-wide for
+ * shadow MMU roots (and for "special" roots, which have no kvm_mmu_page).
+ */
+static inline bool kvm_mmu_root_tracks_host_mmio(struct kvm_mmu_page *root)
+{
+	return root && root->tdp_mmu_page;
+}
+
 static inline bool kvm_vcpu_can_access_host_mmio(struct kvm_vcpu *vcpu)
 {
 	struct kvm_mmu_page *root = root_to_sp(vcpu->arch.mmu->root.hpa);
 
-	if (root)
+	if (kvm_mmu_root_tracks_host_mmio(root))
 		return READ_ONCE(root->has_mapped_host_mmio);
 
 	return READ_ONCE(vcpu->kvm->arch.has_mapped_host_mmio);
-- 
2.34.1

