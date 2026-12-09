Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777959;
	b=f0mnSTSNlYQUSsLiSWOkQjF6RJAPkAAoI50w71roAlkYPXHjz1z66gTyCFDTYEUy1b6o
	 5T7rOVdpe4zCB4f8xSdzRGOY3uqwlzbC4FEsrXJAlR0K72cWg9ZvJUVm4hy3vSiVCNSQ1
	 7Ye3HU6WaJZ2efZqjoGeIUJcVq7D68rHwHLei9CeguOgrh2VgiMEfKm26F6wGf2quRjCp
	 fVF/RGZuW1k5RFssZjSLoTHrLZS3KroBODjPjAb0ZXMSchGrP+65IPMlCABF7Hp/teVuU
	 2F+/oPTZamxRvIABCSnE38foAYZT8HUT46HYjwjow2ifKtu6VJoYVmB9N0HGmhwQl4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777959;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gxXbn2Gdg02oyZXSUyWhgiyblEhsTaKKm6gOHLNSFUk=;
	b=psWNvPSWf3kXkU3uAPdL7Pv9BLgf4zRkdfH45yH2d629cJVxSXnMNz6l14JphARs47YB
	 eBi4dqN2VlKOoDHKRiTPhEs6Z07dpeOIgptrGXzajSIzu2bMa6oL2j6hjj6unGmdM9RB1
	 F79gRbgIhaHCQx4pgfBYGSTbI6Syl5wSgZJ36WuHuNihlYIsNE+BggoyQG8v+SXZYM+13
	 bN3N3QYJaDyPipmCd0zI6Maf5vgosXI/lbfySp3yEyEV5fpCZfUAhJq4kVtYDfRGkkxMI
	 CJbAgEVov5Vf20IATtofdBwESCH9ocb4i+JTVBezwNhBz5Q9Iw1CGT7C+izutxQNuFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4XwzOGH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5632E606C37E;
	Wed,  9 Dec 2026 00:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4XwzOGH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBE341F01559;
	Wed,  9 Dec 2026 00:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777959;
	bh=gxXbn2Gdg02oyZXSUyWhgiyblEhsTaKKm6gOHLNSFUk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c4XwzOGHXdafjkAbbyyoGzVkY4MvUUE4JZb3Lcyybt7/DTUA5tMgJ5N9315zTny3s
	 k/zAPnyjdrQzRBekSqHil6oCc2zKuYTg5LmzqiPcCEPk6+q9jH/ZuSHwBah+Zsd55w
	 Ara0eFpCDNXls8S1RCb6AwO4/rkaAq3EqbknXIP7eMG3UwtdlOYx5PANjg/bby2hnD
	 MRWJT3dzIo1IgD2EL7vstPIFxBxN6lLHPfZHMCoIv+WLdezjFZeGMX3vquZK7pekJz
	 pX2iKGiAEafOYXrBhFPpV0dWAAkqikHru2jMutQkaFnw7qbiUMV05jB37LBestdQaE
	 24VGjRv9Pg23A==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>
Subject: [PATCH v4 20/27] KVM: x86: Add KVM_REQ_MMU_SYNC_ALL_ROOTS
Date: Wed,  9 Dec 2026 00:58:55 +0000
Message-ID: <20261209005902.2515312-21-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209005902.2515312-1-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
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

Add a new x86 request to sync all roots, current and previous. This will
be used when syncing the shadow NPTs on nested VMRUN when an ASID flush
(or new ASID) is requested by L1, as all physical translations in all
roots should be sync'd (since shadow mappings are not tagged with an
ASID).

Refactor syncing all roots (currently only done by
kvm_vcpu_flush_tlb_guest()) to a helper, and use it to handle the
request.

Clear KVM_REQ_MMU_SYNC when handling KVM_REQ_MMU_SYNC_ALL_ROOTS as the
latter is a superset. Do not do so inside kvm_mmu_sync_all_roots(), to
avoid any subtle behavioral changes from kvm_vcpu_flush_tlb_guest()
clearing KVM_REQ_MMU_SYNC. It makes sense to always clear it when
syncing the MMU, but there might be weird dependencies on the sync only
happening before the actual vCPU run, and kvm_vcpu_flush_tlb_guest() is
called in other code paths than handling KVM_REQ_TLB_FLUSH_GUEST before
vCPU run.

No functional change intended.

Reviewed-by: Lai Jiangshan <jiangshanlai@gmail.com>
Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/include/asm/kvm_host.h |  1 +
 arch/x86/kvm/mmu.h              |  7 +++++++
 arch/x86/kvm/x86.c              | 11 ++++++++---
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
index 0d94634abcb03..cb8fddee2f3b6 100644
--- a/arch/x86/include/asm/kvm_host.h
+++ b/arch/x86/include/asm/kvm_host.h
@@ -132,6 +132,7 @@
 	KVM_ARCH_REQ_FLAGS(33, KVM_REQUEST_WAIT | KVM_REQUEST_NO_WAKEUP)
 #define KVM_REQ_UPDATE_PROTECTED_GUEST_STATE \
 	KVM_ARCH_REQ_FLAGS(34, KVM_REQUEST_WAIT)
+#define KVM_REQ_MMU_SYNC_ALL_ROOTS	KVM_ARCH_REQ(35)
 
 #define INVALID_PAGE (~(hpa_t)0)
 #define VALID_PAGE(x) ((x) != INVALID_PAGE)
diff --git a/arch/x86/kvm/mmu.h b/arch/x86/kvm/mmu.h
index 47d90575e1793..3513d94767854 100644
--- a/arch/x86/kvm/mmu.h
+++ b/arch/x86/kvm/mmu.h
@@ -170,6 +170,13 @@ void kvm_mmu_unload(struct kvm_vcpu *vcpu);
 void kvm_mmu_free_obsolete_roots(struct kvm_vcpu *vcpu);
 void kvm_mmu_sync_roots(struct kvm_vcpu *vcpu);
 void kvm_mmu_sync_prev_roots(struct kvm_vcpu *vcpu);
+
+static inline void kvm_mmu_sync_all_roots(struct kvm_vcpu *vcpu)
+{
+	kvm_mmu_sync_roots(vcpu);
+	kvm_mmu_sync_prev_roots(vcpu);
+}
+
 void kvm_mmu_track_write(struct kvm_vcpu *vcpu, gpa_t gpa, const u8 *new,
 			 int bytes);
 
diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 4f91364017d66..09f1ab71abf0b 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -2034,8 +2034,7 @@ static void kvm_vcpu_flush_tlb_guest(struct kvm_vcpu *vcpu)
 		 * a forced sync of the shadow page tables.  Ensure all the
 		 * roots are synced and the guest TLB in hardware is clean.
 		 */
-		kvm_mmu_sync_roots(vcpu);
-		kvm_mmu_sync_prev_roots(vcpu);
+		kvm_mmu_sync_all_roots(vcpu);
 	}
 
 	kvm_x86_call(flush_tlb_guest)(vcpu);
@@ -8157,8 +8156,14 @@ static int vcpu_enter_guest(struct kvm_vcpu *vcpu)
 			if (unlikely(r))
 				goto out;
 		}
-		if (kvm_check_request(KVM_REQ_MMU_SYNC, vcpu))
+
+		if (kvm_check_request(KVM_REQ_MMU_SYNC_ALL_ROOTS, vcpu)) {
+			kvm_mmu_sync_all_roots(vcpu);
+			kvm_clear_request(KVM_REQ_MMU_SYNC, vcpu);
+		} else if (kvm_check_request(KVM_REQ_MMU_SYNC, vcpu)) {
 			kvm_mmu_sync_roots(vcpu);
+		}
+
 		if (kvm_check_request(KVM_REQ_LOAD_MMU_PGD, vcpu))
 			kvm_mmu_load_pgd(vcpu);
 
-- 
2.56.1.987.g2ec0ab4260-goog

