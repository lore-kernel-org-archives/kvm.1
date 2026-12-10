Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932993;
	b=rc/N7xxgVEY7C0bHnUImzpHvPbJeuYDE5sXbjdRRwvGN/o8igEWCr60n3WidcDKc18wW
	 8Ludu+MX2DLNfoVXz1xmDEoX95GRLRLFRnCtzy7BMzbjbLLz075Ny4IkB863r0Sv5C+e5
	 B7+Akb1VIj3Cfse8AsgUUApGyVir1KhewV/iSkPWHwHMtmcJpyMc8Xi778Z8TEQN832aE
	 k0D8clR6HFlV6QgP+MdxG7WXibOxILg0EEpeq0hA6VMnoKra2tlCUaIolzxO8T3ghs2qF
	 WUrsH3QcA8QLd4s5EolKcCcUmVAECWGQvkY7qiZCmcY/NW99KiIVvbSyIIG4nPrpWiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=teOl6C1B2GSzL1z6itUy+jiWMpNQ/QIf+tLm6PRC2Eo=;
	b=TDjm8tIr/TWtQx1ByZqPMGpeUSRoKrJJkWoUij6cv7EO7247P4MxjaUaCiuJ/wUjSTxj
	 gHm6woMQsfrrcjI3vzq8BlimIMlEWVtcUpl4kIKwaxJm75Rlei4IvzbJuLI5SwaOhpXuY
	 XoX4WSW4RYE9RXja0omQdkbUCyznXr93Qu9dw+1LKV94O+UD4C2XNYxNtbUmDK/wi7hTH
	 oT45V67wmo8jD8XRDZ/wB5Kuun14ot58Nt9ZX8k82r3SR0ZRVrdMlXo8k2O24w0NxkyJw
	 y88at1jtb75A6JWG3RcZ28+ebiH26uf/EtIFCs845Ib7VAL/CUf545CWR19vMPD0mwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJl3jLCk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134A4606A33C;
	Thu, 10 Dec 2026 20:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJl3jLCk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 987011F00A07;
	Thu, 10 Dec 2026 20:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932992;
	bh=teOl6C1B2GSzL1z6itUy+jiWMpNQ/QIf+tLm6PRC2Eo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kJl3jLCksKHq94s34aOoiF/FC3TIcup0eFAUSr1qJSzJNlsCVTsb4JI2sRa5Yb7WK
	 xUFQLrtc0ngl7vq+co6BXd524hU8NA3PJa1PhE4nqF9ngzTQzmfef5XzuVXNXot9VP
	 XGqa+EParTN/0UdgK/zgSQEZcDeT3B086wRAoSI5CSsnC4bj400MgkoVUJaj+cOGGf
	 oij2a9jUhrBSZHGRyc6qAUqPMQ0RIf+RYHXRGwZkZULrSydnACoFyCR7zJ7u+/0ZJm
	 W1nKSfen2Y9CYcJqP1EhCJrHksdTmBbqDfyplGgyOQZw1j30W+15IbEPi/J0qrCRzy
	 lXvqDk1tD8Usw==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Nathan Tempelman <natet@google.com>,
	Peter Gonda <pgonda@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] KVM: SEV: Always clear ASID->VMCB tracking on SEV VM destruction
Date: Thu, 10 Dec 2026 20:03:02 +0000
Message-ID: <20261210200303.769043-5-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210200303.769043-1-yosry@kernel.org>
References: <20261210200303.769043-1-yosry@kernel.org>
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

Clear per-CPU ASID->VMCB tracking for a VM's ASID when it is destroyed
rather than when the ASID is freed. For mirror VMs, the ASID can outlive
the VM and its VMCBs, leaving dangling pointers to the freed VMCBs.  If
the freed VMCBs are re-allocated as VMCBs for a VM using the same ASID
(e.g. during VM mirroring/migration), the tracking can miss a TLB flush.

Clear the tracking in the pre-destroy hook, before the vCPUs and the
underlying VMCBs are actually freed.

Fixes: 54526d1fd593 ("KVM: x86: Support KVM VMs sharing SEV context")
Cc: stable@vger.kernel.org
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/sev.c | 14 ++++++++++++--
 arch/x86/kvm/svm/svm.c |  1 +
 arch/x86/kvm/svm/svm.h |  2 ++
 3 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index d9f898f7dfdf6..be839b39b9d10 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -337,8 +337,6 @@ static void sev_asid_free(struct kvm_sev_info *sev)
 
 	__set_bit(sev->asid, sev_reclaim_asid_bitmap);
 
-	sev_clear_asid_vmcb_tracking(sev->asid);
-
 	mutex_unlock(&sev_bitmap_lock);
 
 	sev_misc_cg_uncharge(sev);
@@ -2999,6 +2997,18 @@ void sev_vm_init(struct kvm *kvm)
 	}
 }
 
+void sev_vm_pre_destroy(struct kvm *kvm)
+{
+	if (!sev_guest(kvm))
+		return;
+
+	/*
+	 * Clear the ASID->VMCB tracking before destroying vCPUs, to avoid
+	 * leaving a dangling VMCB reference from the VM being destroyed.
+	 */
+	sev_clear_asid_vmcb_tracking(sev_get_asid(kvm));
+}
+
 void sev_vm_destroy(struct kvm *kvm)
 {
 	struct kvm_sev_info *sev = to_kvm_sev_info(kvm);
diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 4d87260105554..9dccaecae604a 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5427,6 +5427,7 @@ static void svm_vcpu_deliver_sipi_vector(struct kvm_vcpu *vcpu, u8 vector)
 static void svm_vm_pre_destroy(struct kvm *kvm)
 {
 	avic_vm_pre_destroy(kvm);
+	sev_vm_pre_destroy(kvm);
 }
 
 static void svm_vm_destroy(struct kvm *kvm)
diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
index 1c7727d47125c..f15e5c7243fec 100644
--- a/arch/x86/kvm/svm/svm.h
+++ b/arch/x86/kvm/svm/svm.h
@@ -1001,6 +1001,7 @@ void sev_snp_reload_vmsa(struct kvm_vcpu *vcpu);
 int sev_vcpu_create(struct kvm_vcpu *vcpu);
 void sev_free_vcpu(struct kvm_vcpu *vcpu);
 void sev_vm_init(struct kvm *kvm);
+void sev_vm_pre_destroy(struct kvm *kvm);
 void sev_vm_destroy(struct kvm *kvm);
 void __init sev_set_cpu_caps(void);
 void __init sev_hardware_setup(void);
@@ -1030,6 +1031,7 @@ static inline int sev_vcpu_create(struct kvm_vcpu *vcpu) { return 0; }
 static inline void sev_free_vcpu(struct kvm_vcpu *vcpu) {}
 static inline void sev_vm_init(struct kvm *kvm) {}
 static inline void sev_vm_destroy(struct kvm *kvm) {}
+static inline void sev_vm_pre_destroy(struct kvm *kvm) {}
 static inline void __init sev_set_cpu_caps(void) {}
 static inline void __init sev_hardware_setup(void) {}
 static inline void sev_hardware_unsetup(void) {}
-- 
2.56.1.987.g2ec0ab4260-goog

