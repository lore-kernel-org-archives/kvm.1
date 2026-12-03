Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341789;
	b=DG+BcslH1orUWthtO3J1pcHTVQqQ59iFhNalgzEXyOqKkU1A6Sdk5VYBm5qzus2gW3MC
	 j7NGu6FBwZn2lp5qjOwxz1pD7EjWYTm8IfSNdhycVCWgPJ6qPLIp2d3C8Zb5wq6kLWqEO
	 ptHAHhe0Dk9QTGHIXylcnATNhdJ5SbDBIOsYVBTa9ZzNUww8qSDoMgMpy3c1duMUJ3GiV
	 3fj8xUosElH9KlbvvRxzdhpYRyz1H/NGJMqP1P0WAKqeMDphYd9LQGlCYWtu/1BZ4gKrI
	 1cJl+9f+FC3Tjs87D5x8ytqDPww0sS8BChUZx3PdDf+MLseP3e9b6f9/6W6vPANwQhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341789;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=vsWndIqQ9Iczf4uwRJDLQDPAd6NbAdx17m6QLvo0bz4=;
	b=KSxulPaZ8ia8JoVitfhs5Vs5Sk3ThcUpmb2e7Q/vPwCDunsm9EpS4+GDrgdmrmdvYp17
	 7JOIk89K6p+528Etj+7+n4c5sGWW6VNfG7DmRm4mAV0xFGFCAuK8+9nRIS6woe91TGW7D
	 FfC7/xhieZdpPsknxbBgjNDNm6+Y/Glwh/sqgRxVUH/qE+tXCrTSKE52qjhKQGNJXpawf
	 lyI77U/3TAamoh14a7hNgWUozkawcy4I5Q74eWz82Ayfc5oTU7RATYEtv+YKWDYUqLmG3
	 UYbUysvtxlBpPNVkn5g54ECgewh5Z2IAog0YjbE6Ae9Go0npmFJf01CZud7N0n1yb+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=DUuUSOgl;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17475606A330;
	Thu,  3 Dec 2026 23:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17475606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=DUuUSOgl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796341784; x=1796600984;
	bh=vsWndIqQ9Iczf4uwRJDLQDPAd6NbAdx17m6QLvo0bz4=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=DUuUSOglt0NbTc3E3NBvgNbwLExtrmM78B9oxQ1TW1uK91mpx1zatZNwxVV9gdCdP
	 Y3az+Jw+AFGKyRmm06Rk5pDhrqELX1G3JB6x/T6wm47j6JkYV8F7q3DBu8hEDLJqSB
	 peRA5yzOmJlGyExMTPemvyczKJMUct6OSwpvDMRItdYIUp1NjgheqDnd5WRKMJR6OY
	 FothgTSkUhENFghTNCs2J0bNEexba3CCCUN2Yu58+RmfM8HixLokUl07SHc2SZO/MD
	 WWj7tzug0Zxv69ejWUHatCGF0wBBR6T9p9XFEg7cbla/wpwCy43obahPgscrYQD6S+
	 Yh7/IT5g8Wjxg==
X-Pm-Submission-Id: 4jgWZF5M7Sz2ScNb
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 04 Dec 2026 00:49:14 +0100
Subject: [PATCH 01/10] KVM: nVMX: Allow CET entry/exit controls with
 enlightened VMCS
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-nested-sss-v1-1-57de06f58b2b@reusswig.codes>
References: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes>
In-Reply-To: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Jon Kohler <jon@nutanix.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Chao Gao <chao.gao@intel.com>, Maxim Levitsky <mlevitsk@redhat.com>, 
 Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Panayotis Katsaloulis <panayotis@panayotis.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=7962; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=MyKlpgUuwLA6OnJ9oUUUAsNYYt0kvoCXT6oyIcZaCps=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrEgAIxWwcC1l4/0+mqhbiJH3+pPJeBC+QihuZd
 MS5aot3wW2JAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxIACAAKCRBgbnKEZUxr
 ggQuD/9lJiN0CtO20uPi2mJ4oo1jrZtUtwlTp8DqSK0Avb0Hd6zGvPfhQRCpZUWlsGWghRJQjtn
 zxVzrvPM+DMizMm929c03TQtWMS+2J/17Rc8wpURbqZDZ/3Hctvj/MXRTZc5vY4SDwoqlt/A+GX
 FD98weJQlIUjmT8YvsEgqdMy1XnAfxyY/5zPHQBMyfcCuhXwGTHU4OtT/sPl0jGMe6BAOfjhgx4
 lSsobIJTQcA5gNa99BalI64rnmGa0/G3vrS8Cno8hLp7JHkigAeDwcWZAh1QFrxxzz8iUljC4+f
 cdg0yzskQ0UIvw/zObIhp8F7+zrJjPS4JRJQG1TLWqN50ASgRQXr2Q34IrsdPgsIQ2EbpREmQm9
 eAZzGtXWuMaWY2zu1kqt76Q9Rie1y7SMdcBcTcrKH5rQTKOSeT3AwhUaZO4rUBduyi44qgzX7Xc
 dAcGgkuBTz0XgNYDuCbJuEiYpIi1CAaOAqZ1tbvFnUgoiCtAd+o+vKijDCKB9uF+Xm/r/dol3I5
 2Tnuc9QP6UT2QDwLkJieFH1PH1agqjkFWnMPr7slThizOHif90eV/rY1D/yEklU23t+RcBLEa8R
 ySCdRLWcEfJmKzlbTcSzTgf/FMF9Q8J3L0Wp9WyvlPrY9uZ1IqhVEdr57Jczu00peCUuT1FsGtG
 6zmioBeJ7BL9Ijg==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Since commit 55a71224bd90 ("KVM: nVMX: allow MBEC with EVMCS"), L1 is
offered mode-based execute control also when it uses the enlightened
VMCS.  Windows Hyper-V then enables CET for its guests and needs the
VM-entry and VM-exit controls that load CET state.  With eVMCS,
nested_evmcs_filter_control_msr() hides them from L1, because they are
missing from EVMCS1_SUPPORTED_VMENTRY_CTRL and
EVMCS1_SUPPORTED_VMEXIT_CTRL, and the CET fields of the eVMCS are
neither in vmcs_field_to_evmcs_1[] nor copied to and from vmcs12.

Add the CET fields (GUEST_S_CET, GUEST_SSP, GUEST_INTR_SSP_TABLE,
HOST_S_CET, HOST_SSP, HOST_INTR_SSP_TABLE) to the field table, using
the clean-field groups of the entries that were commented out, copy
them in copy_enlightened_to_vmcs12() and the guest fields back in
copy_vmcs12_to_enlightened(), and allow the two controls.

This alone does not make Windows boot: Hyper-V also needs supervisor
shadow-stack control for nested EPT, which is added later in this
series.

Fixes: 55a71224bd90 ("KVM: nVMX: allow MBEC with EVMCS")
Reported-by: Panayotis Katsaloulis <panayotis@panayotis.com>
Closes: https://lore.kernel.org/kvm/58dcd595e3187d335e103a042d196cb7@panayotis.com/
Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 arch/x86/kvm/vmx/hyperv_evmcs.c | 24 ++++++++++++------------
 arch/x86/kvm/vmx/hyperv_evmcs.h |  6 ++++--
 arch/x86/kvm/vmx/nested.c       | 31 +++++++++++++------------------
 3 files changed, 29 insertions(+), 32 deletions(-)

diff --git a/arch/x86/kvm/vmx/hyperv_evmcs.c b/arch/x86/kvm/vmx/hyperv_evmcs.c
index cc728c9a3de5..f00e4edf1e6c 100644
--- a/arch/x86/kvm/vmx/hyperv_evmcs.c
+++ b/arch/x86/kvm/vmx/hyperv_evmcs.c
@@ -128,23 +128,23 @@ const struct evmcs_field vmcs_field_to_evmcs_1[] = {
 		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_CONTROL_GRP2),
 	EVMCS1_FIELD(TSC_MULTIPLIER, tsc_multiplier,
 		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_CONTROL_GRP2),
+	EVMCS1_FIELD(GUEST_S_CET, guest_ia32_s_cet,
+		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_GRP1),
+	EVMCS1_FIELD(GUEST_SSP, guest_ssp,
+		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_BASIC),
+	EVMCS1_FIELD(GUEST_INTR_SSP_TABLE, guest_ia32_int_ssp_table_addr,
+		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_GRP1),
+	EVMCS1_FIELD(HOST_S_CET, host_ia32_s_cet,
+		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_HOST_GRP1),
+	EVMCS1_FIELD(HOST_SSP, host_ssp,
+		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_HOST_GRP1),
+	EVMCS1_FIELD(HOST_INTR_SSP_TABLE, host_ia32_int_ssp_table_addr,
+		     HV_VMX_ENLIGHTENED_CLEAN_FIELD_HOST_GRP1),
 	/*
 	 * Not used by KVM:
 	 *
-	 * EVMCS1_FIELD(0x00006828, guest_ia32_s_cet,
-	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_GRP1),
-	 * EVMCS1_FIELD(0x0000682A, guest_ssp,
-	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_BASIC),
-	 * EVMCS1_FIELD(0x0000682C, guest_ia32_int_ssp_table_addr,
-	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_GRP1),
 	 * EVMCS1_FIELD(0x00002816, guest_ia32_lbr_ctl,
 	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_GUEST_GRP1),
-	 * EVMCS1_FIELD(0x00006C18, host_ia32_s_cet,
-	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_HOST_GRP1),
-	 * EVMCS1_FIELD(0x00006C1A, host_ssp,
-	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_HOST_GRP1),
-	 * EVMCS1_FIELD(0x00006C1C, host_ia32_int_ssp_table_addr,
-	 *	     HV_VMX_ENLIGHTENED_CLEAN_FIELD_HOST_GRP1),
 	 */
 
 	/* 64 bit read only */
diff --git a/arch/x86/kvm/vmx/hyperv_evmcs.h b/arch/x86/kvm/vmx/hyperv_evmcs.h
index 052b62b8ed8e..a6e9210e4fa5 100644
--- a/arch/x86/kvm/vmx/hyperv_evmcs.h
+++ b/arch/x86/kvm/vmx/hyperv_evmcs.h
@@ -104,7 +104,8 @@
 	 VM_EXIT_LOAD_IA32_EFER |					\
 	 VM_EXIT_CLEAR_BNDCFGS |					\
 	 VM_EXIT_PT_CONCEAL_PIP |					\
-	 VM_EXIT_CLEAR_IA32_RTIT_CTL)
+	 VM_EXIT_CLEAR_IA32_RTIT_CTL |					\
+	 VM_EXIT_LOAD_CET_STATE)
 
 #define EVMCS1_SUPPORTED_VMENTRY_CTRL					\
 	(VM_ENTRY_ALWAYSON_WITHOUT_TRUE_MSR |				\
@@ -115,7 +116,8 @@
 	 VM_ENTRY_LOAD_IA32_EFER |					\
 	 VM_ENTRY_LOAD_BNDCFGS |					\
 	 VM_ENTRY_PT_CONCEAL_PIP |					\
-	 VM_ENTRY_LOAD_IA32_RTIT_CTL)
+	 VM_ENTRY_LOAD_IA32_RTIT_CTL |					\
+	 VM_ENTRY_LOAD_CET_STATE)
 
 #define EVMCS1_SUPPORTED_VMFUNC (0)
 
diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index 1a98f28651f7..a7c8bbdfe4ca 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -1758,10 +1758,7 @@ static void copy_enlightened_to_vmcs12(struct vcpu_vmx *vmx, u32 hv_clean_fields
 		vmcs12->guest_rflags = evmcs->guest_rflags;
 		vmcs12->guest_interruptibility_info =
 			evmcs->guest_interruptibility_info;
-		/*
-		 * Not present in struct vmcs12:
-		 * vmcs12->guest_ssp = evmcs->guest_ssp;
-		 */
+		vmcs12->guest_ssp = evmcs->guest_ssp;
 	}
 
 	if (unlikely(!(hv_clean_fields &
@@ -1809,12 +1806,9 @@ static void copy_enlightened_to_vmcs12(struct vcpu_vmx *vmx, u32 hv_clean_fields
 		vmcs12->host_gs_selector = evmcs->host_gs_selector;
 		vmcs12->host_tr_selector = evmcs->host_tr_selector;
 		vmcs12->host_ia32_perf_global_ctrl = evmcs->host_ia32_perf_global_ctrl;
-		/*
-		 * Not present in struct vmcs12:
-		 * vmcs12->host_ia32_s_cet = evmcs->host_ia32_s_cet;
-		 * vmcs12->host_ssp = evmcs->host_ssp;
-		 * vmcs12->host_ia32_int_ssp_table_addr = evmcs->host_ia32_int_ssp_table_addr;
-		 */
+		vmcs12->host_s_cet = evmcs->host_ia32_s_cet;
+		vmcs12->host_ssp = evmcs->host_ssp;
+		vmcs12->host_ssp_tbl = evmcs->host_ia32_int_ssp_table_addr;
 	}
 
 	if (unlikely(!(hv_clean_fields &
@@ -1932,11 +1926,11 @@ static void copy_enlightened_to_vmcs12(struct vcpu_vmx *vmx, u32 hv_clean_fields
 		vmcs12->guest_activity_state = evmcs->guest_activity_state;
 		vmcs12->guest_sysenter_cs = evmcs->guest_sysenter_cs;
 		vmcs12->guest_ia32_perf_global_ctrl = evmcs->guest_ia32_perf_global_ctrl;
+		vmcs12->guest_s_cet = evmcs->guest_ia32_s_cet;
+		vmcs12->guest_ssp_tbl = evmcs->guest_ia32_int_ssp_table_addr;
 		/*
 		 * Not present in struct vmcs12:
-		 * vmcs12->guest_ia32_s_cet = evmcs->guest_ia32_s_cet;
 		 * vmcs12->guest_ia32_lbr_ctl = evmcs->guest_ia32_lbr_ctl;
-		 * vmcs12->guest_ia32_int_ssp_table_addr = evmcs->guest_ia32_int_ssp_table_addr;
 		 */
 	}
 
@@ -2046,6 +2040,9 @@ static void copy_vmcs12_to_enlightened(struct vcpu_vmx *vmx)
 	 * evmcs->vm_entry_msr_load_count = vmcs12->vm_entry_msr_load_count;
 	 * evmcs->guest_ia32_perf_global_ctrl = vmcs12->guest_ia32_perf_global_ctrl;
 	 * evmcs->host_ia32_perf_global_ctrl = vmcs12->host_ia32_perf_global_ctrl;
+	 * evmcs->host_ia32_s_cet = vmcs12->host_s_cet;
+	 * evmcs->host_ssp = vmcs12->host_ssp;
+	 * evmcs->host_ia32_int_ssp_table_addr = vmcs12->host_ssp_tbl;
 	 * evmcs->encls_exiting_bitmap = vmcs12->encls_exiting_bitmap;
 	 * evmcs->tsc_multiplier = vmcs12->tsc_multiplier;
 	 *
@@ -2054,13 +2051,7 @@ static void copy_vmcs12_to_enlightened(struct vcpu_vmx *vmx)
 	 * evmcs->exit_io_instruction_esi = vmcs12->exit_io_instruction_esi;
 	 * evmcs->exit_io_instruction_edi = vmcs12->exit_io_instruction_edi;
 	 * evmcs->exit_io_instruction_eip = vmcs12->exit_io_instruction_eip;
-	 * evmcs->host_ia32_s_cet = vmcs12->host_ia32_s_cet;
-	 * evmcs->host_ssp = vmcs12->host_ssp;
-	 * evmcs->host_ia32_int_ssp_table_addr = vmcs12->host_ia32_int_ssp_table_addr;
-	 * evmcs->guest_ia32_s_cet = vmcs12->guest_ia32_s_cet;
 	 * evmcs->guest_ia32_lbr_ctl = vmcs12->guest_ia32_lbr_ctl;
-	 * evmcs->guest_ia32_int_ssp_table_addr = vmcs12->guest_ia32_int_ssp_table_addr;
-	 * evmcs->guest_ssp = vmcs12->guest_ssp;
 	 */
 
 	evmcs->guest_es_selector = vmcs12->guest_es_selector;
@@ -2154,6 +2145,10 @@ static void copy_vmcs12_to_enlightened(struct vcpu_vmx *vmx)
 
 	evmcs->guest_bndcfgs = vmcs12->guest_bndcfgs;
 
+	evmcs->guest_ia32_s_cet = vmcs12->guest_s_cet;
+	evmcs->guest_ssp = vmcs12->guest_ssp;
+	evmcs->guest_ia32_int_ssp_table_addr = vmcs12->guest_ssp_tbl;
+
 	return;
 #else /* CONFIG_KVM_HYPERV */
 	KVM_BUG_ON(1, vmx->vcpu.kvm);

-- 
2.53.0

