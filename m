Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118717;
	b=eygw+7zm6XLUGYTwxSfV5+i6Sz8271VV6Yc0kuG/3l0k5I9ZDyucDBfghtOYsKi8wawD
	 Jqwna5IX5ghGOqKX6uiBR6Te4k8CAiGt9LgturQPR2o3DcV4/W7nyWAWgvdls7SVSX4V3
	 T2yzD/q7ZsNlpNs+69erESVz4wAec58JpFBxacwgHV3XEvwh4QkqwyngxavigtTYsUE6b
	 +3R3/rh7zh9aE0Reu//de/5RbTiFzH1LBtcgTKRmRo7Jvi7+HbeQzhUlyz2+AZ+oI08tY
	 /OHvr+FGFuVjBo/pBJQsaQRH6cXRnG1+RAnUE5x4MmY0SQRKAPITjUUO2KjNsu+F5dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5qu+M57knBA7LPCNUcC06MBrD5m88Q83dXlYxaDip/4=;
	b=Lm3u6M53Eazi6O5g4ca8rBNCPHtQ2QXO1IAJOJcZyS+CtMCR/4vEqrzBoQA+0QldBPuf
	 k/lFvVC07RopyFgXV9Chcnz7kPZT3KZWsUrAXeBdjglWWVD8oqQIUZgCQlFGejwtxJGm9
	 q9sZ0R6g7hxqqLxVkVDU2SQmqV88QU+ytbLVH6vBy4f8CLNRn9dah+tsO3UZ0CUDzNtXK
	 Jf8EktTKlF6ECvt/FDLYjaPifa3duHA0l4Yv6BJt0O3AqhCXokNHfpI6FVVSu54n5wy5v
	 IFmFX/bUHZmcI/DmAobr08LuDfWMnc67YTTM05FR/T6ZrbnsyVYSCtXmXjjDQyl8F6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aHjz/rjZ";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0A0606A680
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 23:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0A0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aHjz/rjZ
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so869215b3a.2
        for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 15:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118715; x=1797723515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5qu+M57knBA7LPCNUcC06MBrD5m88Q83dXlYxaDip/4=;
        b=aHjz/rjZxB8KYazC+FitRFKZjGB4m2+5ngJTqAkDM9Ntvd+yPAiN+sF0rD37j+3a9t
         v8kOHKaG5qMSH+Kjr+f1L1ehKzg9QfswWWyhbyBkmOmdkD18ifF68+awaOoi6jLND7GY
         514R8ncnIGzrLf/MHpDATEKZf45RObv4N29h4gyxSnhyzbN5JX6ILiqdXtoJlgIlnSG3
         C7oWDNO/S8MzyS39SWSII9BnbYXS/5Ht0GxuO01jyHQi4Wcm069TObGy7u2UGtI3q0WB
         ZOaDP3tUVoahSQmHoQV7bCMyxpGm11hQg80BzCGv+YG8X6VlvjJrMNwvjcQRMTjgAvL1
         10Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118715; x=1797723515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5qu+M57knBA7LPCNUcC06MBrD5m88Q83dXlYxaDip/4=;
        b=HnaGajL+mWuDC/UYUvZBvTv4NQKUDEprmU1TFAKGfAzawQA/QonzaLSg1fBF6istb8
         vtWsQBedjH/4jcPqDAx/87xTZmpmCih6led4Osr8OVTvtNq36BZ3fy1Gk6OhvU3Z9Aau
         J5tsDF4wX26UR+V8KiCiviv8BGKTkBCgsYVcAdI8651mloH78AljFU9Lu6jjnkMTxiTx
         VLh6rug3tntfU3sutE4cOIKYfgag10+cjexTvvW73R/tEjzCPNDSsAaPmkgsxh3EvWB5
         j+H72Cuyodt08bFxOG95VQBvtf2rHIZumP6F/Asuq0Qu4y9z3Shb7DaTwSVOHTUgWXB7
         4miw==
X-Forwarded-Encrypted: i=1; AL+hErFIiJwY0y3IUvXCluDcY1Xmo62AyGTmJJELtlrgiqIDZ4Ohy6vPgtMdiLNzI0C0NHbnygg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLIu4Ci2H6AxCZvXNPmUGytZjRhKqxDdhr1wOaua6YLzdNw/0i
	ksRk+qm5U7ZD5mHxlg6AZ6PX7+aQrokEyrm430NnGqow3vDf+PNkpUzk
X-Gm-Gg: AZFdTZfkbPD8wVb5KZqCRJ41kBZXutN98hZBU0iBm7WKnG3ATk6XoWL2yLYcT+crUpj
	c1YzLyq9rjnnbiz0BquxoElRFHH9REvog2LkFUyS93DVPhgisfHMxppoZxjTCsg9bOsRwDmoQQH
	w+gyscX74q/BUVecCqxaI/U1ylKi9AyYYJXpLb6kcimK9/XmhcTc4e5AVsdSP3PKkM+OxK2uWAy
	uft8ab0b3P26IZkDHCel8D33CR31ia3WRTM20/ay8+zWF4DRFDk2LH29NU2TJqDawlsSrDrSErz
	VMiOc5arj8kLJnWQwyTQgJk/DqCqE3O+Dy4y7QOYlSw+ZYeFqjKwvv21R254WGuKI4Sm9D0sfSW
	qzUduOCFzTD2QYhApi0bw+dJ8n4ZmIuQB5+iJ0DKtqjfYSti9Cr0hOXdRbIIB985kJPcrs+rkDc
	o3DyFn6j/JbK2zEnMn3utjrV0sdbgrnA0dsLWbcpZ//dxoRuY8SbFFOrVgNblk8GveuZrQJjlHL
	5gDphnRuoUN3+Mp2u98iK0i2SUR7AqQC27qe9UltFZEidyhJz7nj2b5byD9XPMtPZgJNlPUtr8Z
	SeWRJKegTfRvwBBPwuUUwHBDcivXB1Px0corfu0LvexSRnOdAAAPKw3QUyi58Y1MItbI86wlzNn
	W5aayhzAhKSOVqvqaUGhYl4ifslc/Y8PFKh4ljcvDStcIPJAUnRIQ3q6a64j1Lp3TDSDEXvELRi
	1zwpnR5EJCLA==
X-Received: by 2002:a05:6a00:4f96:b0:8e1:8f12:3129 with SMTP id d2e1a72fcca58-8e9e9a08072mr1391409b3a.10.1797118715280;
        Sat, 12 Dec 2026 15:38:35 -0800 (PST)
Received: from cs-arch-srv04.cmpt.sfu.ca (cs-arch-srv04.cmpt.sfu.ca. [142.58.10.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff604sm759420b3a.6.2026.12.12.15.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:38:34 -0800 (PST)
From: Mahmoud Abumandour <ma.mandourr@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Jim Mattson <jmattson@google.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mahmoud Abumandour <ma.mandourr@gmail.com>
Subject: [PATCH v4 2/2] KVM: selftests: Verify nested VM-Exits while vectoring INT3 and INTn
Date: Sat, 12 Dec 2026 15:38:06 -0800
Message-ID: <20261212233806.1736469-3-ma.mandourr@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261212233806.1736469-1-ma.mandourr@gmail.com>
References: <20261212233806.1736469-1-ma.mandourr@gmail.com>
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

Verify that a VM-Exit while L2 is vectoring INT3 or INTn reports the
event and its instruction length, and leaves the VM-Entry instruction
length alone, including VM-Exits that KVM synthesizes.

Signed-off-by: Mahmoud Abumandour <ma.mandourr@gmail.com>
---
 .../kvm/x86/nested_exceptions_test.c          | 81 ++++++++++++++++++-
 1 file changed, 80 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/x86/nested_exceptions_test.c b/tools/testing/selftests/kvm/x86/nested_exceptions_test.c
index e83c1f41703..2c25a8f676e 100644
--- a/tools/testing/selftests/kvm/x86/nested_exceptions_test.c
+++ b/tools/testing/selftests/kvm/x86/nested_exceptions_test.c
@@ -40,12 +40,26 @@
 #define GP_ERROR_CODE_INTEL ((SS_VECTOR * 8) | ERROR_CODE_IDT_FLAG | ERROR_CODE_EXT_FLAG)
 #define GP_ERROR_CODE_ZHAOXIN ((SS_VECTOR * 8) | ERROR_CODE_IDT_FLAG)
 
+/* Software events don't set the "External event" flag. */
+#define GP_ERROR_CODE_SOFT_INT(vector) (((vector) * 8) | ERROR_CODE_IDT_FLAG)
+
 /*
  * Intel and AMD both shove '0' into the error code on #DF, regardless of what
  * led to the double fault.
  */
 #define DF_ERROR_CODE 0
 
+#define INTR_INFO_VALID_MASK		BIT(31)
+#define INTR_TYPE_SOFT_INTR		(4 << 8)
+#define INTR_TYPE_SOFT_EXCEPTION	(6 << 8)
+
+/* Arbitrary, but VM_ENTRY_INSN_LEN isn't the length of INT3 or INTn. */
+#define INTN_VECTOR		0x40
+#define VM_ENTRY_INSN_LEN	7
+
+/* Canonical, but unmapped. */
+#define UNMAPPED_GVA		0x700000000000ull
+
 #define INTERCEPT_SS		(BIT_ULL(SS_VECTOR))
 #define INTERCEPT_SS_DF		(INTERCEPT_SS | BIT_ULL(DF_VECTOR))
 #define INTERCEPT_SS_GP_DF	(INTERCEPT_SS_DF | BIT_ULL(GP_VECTOR))
@@ -70,6 +84,24 @@ static void l2_ss_injected_tf_test(void)
 	GUEST_SYNC(FAKE_TRIPLE_FAULT_VECTOR);
 }
 
+static void l2_int3_test(void)
+{
+	asm volatile("int3");
+}
+
+/* In asm, so that nothing touches the stack before the INTn. */
+extern char l2_intn_test[];
+asm(".pushsection .text\n"
+	"l2_intn_test:\n"
+	"	int $" __stringify(INTN_VECTOR) "\n"
+	"	ud2\n"
+	".popsection");
+
+static void l2_intn_injected_test(void)
+{
+	GUEST_SYNC(INTN_VECTOR);
+}
+
 static void svm_run_l2(struct svm_test_data *svm, void *l2_code, int vector,
 		       u32 error_code)
 {
@@ -172,9 +204,18 @@ static void vmx_run_l2(void *l2_code, int vector, u32 error_code)
 	GUEST_ASSERT(!vmread(GUEST_INTERRUPTIBILITY_INFO));
 }
 
+static void vmx_check_soft_int(u32 type, int vector, u32 insn_len)
+{
+	GUEST_ASSERT_EQ(vmread(IDT_VECTORING_INFO_FIELD),
+			INTR_INFO_VALID_MASK | type | vector);
+	if (insn_len)
+		GUEST_ASSERT_EQ(vmread(VM_EXIT_INSTRUCTION_LEN), insn_len);
+	GUEST_ASSERT_EQ(vmread(VM_ENTRY_INSTRUCTION_LEN), VM_ENTRY_INSN_LEN);
+}
+
 static void l1_vmx_code(struct vmx_pages *vmx)
 {
-	unsigned long cr0;
+	unsigned long cr0, rsp;
 
 	prepare_for_vmx_operation(vmx);
 
@@ -193,6 +234,29 @@ static void l1_vmx_code(struct vmx_pages *vmx)
 	vmx_run_l2(l2_ss_injected_gp_test, GP_VECTOR,
 		   host_cpu_is_zhaoxin ? GP_ERROR_CODE_ZHAOXIN : GP_ERROR_CODE_INTEL);
 
+	/* INT3 and INTn also #GP, due to the empty IDT. */
+	vmwrite(VM_ENTRY_INSTRUCTION_LEN, VM_ENTRY_INSN_LEN);
+	vmx_run_l2(l2_int3_test, GP_VECTOR, GP_ERROR_CODE_SOFT_INT(BP_VECTOR));
+	vmx_check_soft_int(INTR_TYPE_SOFT_EXCEPTION, BP_VECTOR, 1);
+	vmx_run_l2(l2_intn_test, GP_VECTOR,
+		   GP_ERROR_CODE_SOFT_INT(INTN_VECTOR));
+	vmx_check_soft_int(INTR_TYPE_SOFT_INTR, INTN_VECTOR, 2);
+
+	/* Without EPT, KVM intercepts the #PF and synthesizes the VM-Exit. */
+	rsp = vmread(GUEST_RSP);
+	vmwrite(GUEST_RSP, UNMAPPED_GVA);
+	vmwrite(GUEST_IDTR_LIMIT, get_idt().size);
+	vmwrite(EXCEPTION_BITMAP, INTERCEPT_SS_GP_DF | BIT_ULL(PF_VECTOR));
+	vmx_run_l2(l2_intn_test, PF_VECTOR, PFERR_WRITE_MASK);
+	vmx_check_soft_int(INTR_TYPE_SOFT_INTR, INTN_VECTOR, 2);
+	vmwrite(GUEST_IDTR_LIMIT, 0);
+	vmwrite(GUEST_RSP, rsp);
+
+	/* Userspace injects INTn and pends its #GP, but can't give a length. */
+	vmx_run_l2(l2_intn_injected_test, GP_VECTOR,
+		   GP_ERROR_CODE_SOFT_INT(INTN_VECTOR));
+	vmx_check_soft_int(INTR_TYPE_SOFT_INTR, INTN_VECTOR, 0);
+
 	vmwrite(EXCEPTION_BITMAP, INTERCEPT_SS_DF);
 	vmx_run_l2(l2_ss_injected_df_test, DF_VECTOR, DF_ERROR_CODE);
 
@@ -340,6 +404,21 @@ int main(int argc, char *argv[])
 	 */
 	queue_ss_exception(vcpu, true);
 	vcpu_run(vcpu);
+
+	/* On VMX, L2 first asks for INTn; inject it with its #GP pending. */
+	if (kvm_cpu_has(X86_FEATURE_VMX)) {
+		assert_ucall_vector(vcpu, INTN_VECTOR);
+		vcpu_events_get(vcpu, &events);
+		events.exception.pending = true;
+		events.exception.nr = GP_VECTOR;
+		events.exception.has_error_code = true;
+		events.exception.error_code = GP_ERROR_CODE_SOFT_INT(INTN_VECTOR);
+		events.interrupt.injected = true;
+		events.interrupt.soft = true;
+		events.interrupt.nr = INTN_VECTOR;
+		vcpu_events_set(vcpu, &events);
+		vcpu_run(vcpu);
+	}
 	assert_ucall_vector(vcpu, DF_VECTOR);
 
 	/*
-- 
2.50.1

