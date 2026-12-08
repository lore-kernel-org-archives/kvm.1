Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738678;
	b=FPKRyeg9y5QpDYtLWbawaW8ozmHCdfPuOs80gGuekmBo0UmAs2EPd0fY87fjPD84tvZK
	 wc9jCf7LSEdpSgZV1q2fsrXFlyot3PQFE/8wo49tI5AM7Qiyimj4OGw5uaivk/LEsehCP
	 EBJGBpOBGvOeCabCyOneUY+Gr5UWvb5BPk9O3WRaV8si9jBGe9ThIr5BEAyndkEzKj0SX
	 8tzfpPsZ72CQsiG92lsgJoZlU5Uze+Ha4pcY5ykEW95fS0obAC3YK52cfq5UtBRffIB2O
	 gs5fdE6jRVE5nER2c37y7Mcyuwynic8Kb9Xfna0Z+8BgMCO8cwkLlaTOrymrc+ntgLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738678;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KqW3lpVsV4d9OOjZQMDpUwcUCczujSMdiao9k9LE8hA=;
	b=a+ow4bkqBocYt715Q9UQD8EDxZLacZ7WzUsCswEHg0ku+wB3W2zIHS6LBFnWnANqYB2m
	 Hc5bllFvfyiJxRT/+1NZEIYjHFqete9cjLxoN1vjGJ5Rkn2LSYNeGEnX6vpnmX8Nsjw2f
	 SIbzC+eZkyUSKR3pTSOJOjMtkJ90gOvf+vnWsDxL3x37+HIITyGeYFox03Fu5wKCGE3Rd
	 qvsm/KJBIaWpd+C4npZ28RdWFPhiU+YYlqn3t9CWF5BrIk4yE2QfKKoEQIBARVtF+rAHu
	 dgGmNJxqMB865CtfUxTenvHFnlDQPIuBDhFz3xLFqXZYtZxrKtQsg2SdygFy4YAqQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8F34606A32D;
	Tue,  8 Dec 2026 14:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F34606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from io.home.8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 3DD26246342;
	Tue,  8 Dec 2026 15:04:29 +0100 (CET)
From: =?UTF-8?q?J=C3=B6rg=20R=C3=B6del?= <joro@8bytes.org>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>
Cc: Michael Roth <michael.roth@amd.com>,
	Liam Merwick <liam.merwick@oracle.com>,
	Vishal Annapurve <vannapurve@google.com>,
	Ninad Naik <ninadnaik07@gmail.com>,
	Joerg Roedel <joerg.roedel@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	coconut-svsm@lists.linux.dev,
	joro@8bytes.org
Subject: [PATCH v5 3/7] KVM: SVM: Implement GET_AP_APIC_IDS NAE event
Date: Tue,  8 Dec 2026 15:04:16 +0100
Message-ID: <20261208140420.2517613-4-joro@8bytes.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208140420.2517613-1-joro@8bytes.org>
References: <20261208140420.2517613-1-joro@8bytes.org>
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

From: Joerg Roedel <joerg.roedel@amd.com>

Implement the GHCB APIC ID List event so an SNP guest can discover its
vCPUs without a broadcast INIT-SIPI sequence. Use the direct VMSA
capability as the userspace opt-in, as Sean suggested, to keep guest
feature discovery stable for existing SNP VMs across kernel updates.

Gate both GHCB feature queries and event dispatch on the same condition.
Check the descriptor range for address overflow and shared writable
backing, and write the descriptor under the vCPU's SRCU read lock.
Ignore surplus pages to bound validation by the size of the descriptor
and allow the request to complete without an interruptible scan. For
undersized requests, return the required page count without writing.

Sashiko flagged that an interrupted scan could leave a false success
response. Codex assisted with feature gating, buffer validation and
build checks.

Signed-off-by: Joerg Roedel <joerg.roedel@amd.com>
---
 arch/x86/include/asm/sev-common.h |  1 +
 arch/x86/include/uapi/asm/svm.h   |  1 +
 arch/x86/kvm/svm/sev.c            | 97 ++++++++++++++++++++++++++++++-
 3 files changed, 96 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/sev-common.h b/arch/x86/include/asm/sev-common.h
index b0a64a49875c..6b2f91f6cd82 100644
--- a/arch/x86/include/asm/sev-common.h
+++ b/arch/x86/include/asm/sev-common.h
@@ -136,6 +136,7 @@ enum psc_op {
 
 #define GHCB_HV_FT_SNP			BIT_ULL(0)
 #define GHCB_HV_FT_SNP_AP_CREATION	BIT_ULL(1)
+#define GHCB_HV_FT_APIC_ID_LIST		BIT_ULL(4)
 #define GHCB_HV_FT_SNP_MULTI_VMPL	BIT_ULL(5)
 
 /*
diff --git a/arch/x86/include/uapi/asm/svm.h b/arch/x86/include/uapi/asm/svm.h
index e80676185092..c9c85891971a 100644
--- a/arch/x86/include/uapi/asm/svm.h
+++ b/arch/x86/include/uapi/asm/svm.h
@@ -118,6 +118,7 @@
 #define SVM_VMGEXIT_AP_CREATE_ON_INIT		0
 #define SVM_VMGEXIT_AP_CREATE			1
 #define SVM_VMGEXIT_AP_DESTROY			2
+#define SVM_VMGEXIT_GET_APIC_IDS		0x80000017ull
 #define SVM_VMGEXIT_SNP_RUN_VMPL		0x80000018ull
 #define SVM_VMGEXIT_SAVIC			0x8000001aull
 #define SVM_VMGEXIT_SAVIC_REGISTER_GPA		0
diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index 18ccab113989..9071959981f3 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -3544,7 +3544,8 @@ static bool sev_es_are_required_ghcb_fields_valid(struct vcpu_svm *svm)
 	case SVM_VMGEXIT_AP_CREATION:
 		return kvm_ghcb_rax_is_valid(svm) ||
 		       lower_32_bits(control->exit_info_1) == SVM_VMGEXIT_AP_DESTROY;
-		break;
+	case SVM_VMGEXIT_GET_APIC_IDS:
+		return kvm_ghcb_rax_is_valid(svm);
 	case SVM_VMGEXIT_MMIO_READ:
 	case SVM_VMGEXIT_MMIO_WRITE:
 	case SVM_VMGEXIT_PSC:
@@ -4261,6 +4262,88 @@ static int sev_snp_ap_creation(struct vcpu_svm *svm)
 	return 0;
 }
 
+struct sev_apic_id_desc {
+	u32 num_entries;
+	u32 apic_ids[];
+};
+
+static bool sev_snp_apic_id_list_enabled(struct kvm_vcpu *vcpu)
+{
+	return is_sev_snp_guest(vcpu) &&
+	       to_kvm_sev_info(vcpu->kvm)->snp_direct_vmsa;
+}
+
+static u64 sev_ghcb_hv_features(struct kvm_vcpu *vcpu)
+{
+	u64 features = GHCB_HV_FT_SUPPORTED;
+
+	if (sev_snp_apic_id_list_enabled(vcpu))
+		features |= GHCB_HV_FT_APIC_ID_LIST;
+
+	return features;
+}
+
+static int sev_snp_get_apic_ids(struct vcpu_svm *svm)
+{
+	struct kvm_vcpu *vcpu = &svm->vcpu;
+	struct kvm *kvm = vcpu->kvm;
+	struct sev_apic_id_desc *desc;
+	unsigned int nr_vcpus, size, nr_pages;
+	unsigned int i;
+	gpa_t gpa, end_gpa;
+	gfn_t gfn;
+
+	nr_vcpus = atomic_read(&kvm->online_vcpus);
+	size = struct_size(desc, apic_ids, nr_vcpus);
+	nr_pages = PFN_UP(size);
+
+	if (vcpu->arch.regs[VCPU_REGS_RAX] < nr_pages) {
+		vcpu->arch.regs[VCPU_REGS_RAX] = nr_pages;
+		return 1;
+	}
+
+	/* Validate only the pages that the descriptor will occupy. */
+	gpa = svm->vmcb->control.exit_info_1;
+	if (!PAGE_ALIGNED(gpa) ||
+	    check_add_overflow(gpa, size - 1, &end_gpa) ||
+	    !page_address_valid(vcpu, gpa) ||
+	    !page_address_valid(vcpu, end_gpa & PAGE_MASK))
+		goto invalid_buffer;
+
+	for (gfn = gpa_to_gfn(gpa); gfn <= gpa_to_gfn(end_gpa); gfn++) {
+		struct kvm_memory_slot *slot = gfn_to_memslot(kvm, gfn);
+
+		if (kvm_is_error_hva(gfn_to_hva_memslot(slot, gfn)) ||
+		    kvm_is_private_gfn(kvm, gfn))
+			goto invalid_buffer;
+	}
+
+	desc = kvzalloc(size, GFP_KERNEL_ACCOUNT);
+	if (!desc)
+		return -ENOMEM;
+
+	desc->num_entries = nr_vcpus;
+	for (i = 0; i < nr_vcpus; i++) {
+		struct kvm_vcpu *listed_vcpu = kvm_get_vcpu(kvm, i);
+
+		if (WARN_ON_ONCE(!listed_vcpu))
+			goto invalid_buffer_free;
+		desc->apic_ids[i] = listed_vcpu->vcpu_id;
+	}
+
+	if (kvm_write_guest(kvm, gpa, desc, size))
+		goto invalid_buffer_free;
+
+	kvfree(desc);
+	return 1;
+
+invalid_buffer_free:
+	kvfree(desc);
+invalid_buffer:
+	svm_vmgexit_bad_input(svm, GHCB_ERR_INVALID_INPUT);
+	return 1;
+}
+
 static int snp_handle_guest_req(struct vcpu_svm *svm, gpa_t req_gpa, gpa_t resp_gpa)
 {
 	struct sev_data_snp_guest_request data = {0};
@@ -4491,7 +4574,7 @@ static int sev_handle_vmgexit_msr_protocol(struct vcpu_svm *svm)
 				  GHCB_MSR_INFO_POS);
 		break;
 	case GHCB_MSR_HV_FT_REQ:
-		set_ghcb_msr_bits(svm, GHCB_HV_FT_SUPPORTED,
+		set_ghcb_msr_bits(svm, sev_ghcb_hv_features(&svm->vcpu),
 				  GHCB_MSR_HV_FT_MASK, GHCB_MSR_HV_FT_POS);
 		set_ghcb_msr_bits(svm, GHCB_MSR_HV_FT_RESP,
 				  GHCB_MSR_INFO_MASK, GHCB_MSR_INFO_POS);
@@ -4631,6 +4714,12 @@ int sev_handle_vmgexit(struct kvm_vcpu *vcpu)
 		return 1;
 	}
 
+	if (control->exit_code == SVM_VMGEXIT_GET_APIC_IDS &&
+	    !sev_snp_apic_id_list_enabled(vcpu)) {
+		svm_vmgexit_bad_input(svm, GHCB_ERR_INVALID_EVENT);
+		return 1;
+	}
+
 	if (!sev_es_are_required_ghcb_fields_valid(svm)) {
 		/*
 		 * Print the exit code even though it may not be marked valid
@@ -4713,7 +4802,7 @@ int sev_handle_vmgexit(struct kvm_vcpu *vcpu)
 		return 1;
 	}
 	case SVM_VMGEXIT_HV_FEATURES:
-		svm_vmgexit_success(svm, GHCB_HV_FT_SUPPORTED);
+		svm_vmgexit_success(svm, sev_ghcb_hv_features(vcpu));
 		return 1;
 	case SVM_VMGEXIT_TERM_REQUEST:
 		pr_info("SEV-ES guest requested termination: reason %#llx info %#llx\n",
@@ -4736,6 +4825,8 @@ int sev_handle_vmgexit(struct kvm_vcpu *vcpu)
 		if (sev_snp_ap_creation(svm))
 			svm_vmgexit_bad_input(svm, GHCB_ERR_INVALID_INPUT);
 		return 1;
+	case SVM_VMGEXIT_GET_APIC_IDS:
+		return sev_snp_get_apic_ids(svm);
 	case SVM_VMGEXIT_GUEST_REQUEST:
 	case SVM_VMGEXIT_EXT_GUEST_REQUEST:
 		if (!PAGE_ALIGNED(control->exit_info_1) ||
-- 
2.53.0

