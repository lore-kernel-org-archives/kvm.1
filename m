Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055992;
	b=Zpli0zp1tC7WmUTNew09Ad0HIU9jie4yF4SwdPsFdhvDPKd3GDB1pr8aOQf+MT9Aob5D
	 +B6Pcp7A7TGdP3YTofsQwe0sIs6C2fpjwum9LPDeP237KT4fBFgCDIqNMyi8cl58glJvs
	 nFH141UuGWm4nBUMs/lNViLopyUsN8cJvKUiNxSpOB7XZVXzcJLmJu2fjCACmf1DYEuC+
	 iz/N15c78h66jPGlJTQIaSa6TdiknFmHs3eoaTVc+wB1JZrQo/wiuGfWijJhMI2+8QyMk
	 sgxq6Yas3PhVcxVw+uoYtql/M/jZNsaaoHzVXOQWrvq+Hy6cOlWpsujtEQyc1sVIqEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ITol1OfiePNfoEOKvvN03n9JUoXqcPNBFmMUFwE5ZXw=;
	b=etyo0K3hQgGc1zp3tQT8GdaHxDgL6SWHTlkA0MIkv8+WH+7b6piqs99nK7Ra5nKVIum8
	 W3Z/QoDk/O6zVc20fpbJqw8c5WuK1EmfrDfJgbPOG8djyQiwfqioG/yE+pId1x47RJ4Sr
	 C8qnxB7zICpaKxHB5EFhDjRNdEJEoLLlaz6HRdCQMZqNetHFu+aIg8jQOg6/TOoMZCrrh
	 31Ww3WiknP+BuxwLaemOPfC9sSDoXxO39t5BXo/PCY0K1BEMOPOx+mDAcACACckJvH/ko
	 x8iZhj1lFxz+ppXbGRKmZYauSn5uKBrFy/nVELa7jThDNeSGAkpkjXy+r1v+3SG0ZqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6IjyPeN;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3776606A685
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 06:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3776606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6IjyPeN
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-1b5e3f5d364so253673c88.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 22:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055991; x=1797660791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ITol1OfiePNfoEOKvvN03n9JUoXqcPNBFmMUFwE5ZXw=;
        b=m6IjyPeNygjZQU0mqXrI0wCrgnDER4Is3sHeGVN4hAH0K7qjxtw3PcdW9QwDYNAKrP
         eqTWkWZUU8V27vpuxRyhsRmWqt3hg+iSKLhn/oNoE24zO97vfWu/rMVl+KkrPo9vQsSo
         YtJlYdg71HLS9tDY6fsmd065nTCM010VutqWWM7u+EAkOWQnuHcYuth9UPHlNAIWR9l9
         NzPpIe5UcaR+rCPoKJ8IniEASfGNjcitmq8iFxv/x0lF+X11tiD8xHnxpfRTCpzpnWlV
         TLLoB5XVj8sA9nzCVhwV9ARqv7Aelb57Ra8jrsZ9DpL5S5Izz8Cdu/EVjLLpR8Jnsci8
         89fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055991; x=1797660791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ITol1OfiePNfoEOKvvN03n9JUoXqcPNBFmMUFwE5ZXw=;
        b=UdigqrpWKhv5Iotm15wvdyMvIpDTe3f2//cfpXKyZ8qW3JUB961CielxywFcSUEx9C
         9ENaF19ZN7DAwHxKQ5IREKXZGPWY4dYwXr7Nv1q2J7JsNJjRotFWNrCbhN20bN4IqRdy
         nLlDvY3WJfkoxaelikqVOqkxlsLVPrZzXEyquw6LC/jC6cFe4+uodwgqA5hjEaYGQhiu
         8uId4BtL2FpRTspcnbpX0+ywWFx+Q6dhzXHC50smysnR9Snj+GAYRjs8AJoFrred+6uy
         +KD7QInj8hQQ/IGigESL23A5qLFtngoNClAbBDEgR4soJpooj1rySNR0TGncRWJIF9s4
         8Vqw==
X-Forwarded-Encrypted: i=1; AL+hErE3Ir8ZOCgkYg9QI87PdJz0y+l7CUFee/bYm702O/fIHDMXknVB4MIwtHxJPxXhl5uSB5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AQTmMo/rC5JtrEThSPMd5y89sWccVBFUbRiC0fiB/dQuQotjU
	laCphFrrdPATPGvkDlWVCYDrHCCDuWt7tvCmY1bq3P/03mnzgBza0V6Bj1evQFqAG9w=
X-Gm-Gg: AZFdTZcTk8ss44ns3TafV8l0FgC85ZD80gp+OlAW3CUpc4hO0BRfHA+H62iixhOKmXE
	12hZeJ1xU0RD+XEhoXaJl0Z4D7QIFBESjlsQSOGpsTV+R9cr8XBtTeOCQ7ofC8ZwFaapzFFoQ+M
	nJg5cwCpQkXS6wY/tgQe210NRb3vRaDY3Hazv0cYSFdFHdHXSu+gyO9Fu8hePf8FQfKvCI5nJ87
	Q86qyyzEP3Ieg66zwJ20xFQnRT2T68Xh3k0ZRHn+Iq1saA39kNCP0SrLQmaf9aax+SzMSBaK4hu
	UzX6QGglv/HxLqzNLgx/lJCGYRsagX9mYVSjoqoK1Hmvb1zCXiwr/djnyxMh0CbhLJZWrw0ROSU
	9HMFGu+wvfy8Bd5F/yr4/F080rhTwiHKJ+mAeydxljS4Z0BkW052Q788X+494zad2cghXUJEACf
	xSvcUNIQy/yKEmtReuQMHoanXn7w314s1nV7WsV7/7X65SJZ6uKG6USW90/t7HTiGDNcZO3buDw
	z5qDzkBxX5zFRz6NuAcQEAGt/DL7iKjvBppXk6Y5SUoHKbtggGtWSc33lpZ+ZehHiZhRqCB39vc
	vFKZ7ZCvskee8L9LOPyRZzz1tfituJTndBbmf/xyQWcYtNOd9XSDvODYt5NLc9QpQwbJDtZyjS7
	sXsved1w=
X-Received: by 2002:a05:701a:cc1a:10b0:160:a80f:3ed2 with SMTP id a92af1059eb24-1b625190559mr37259c88.10.1797055990480;
        Fri, 11 Dec 2026 22:13:10 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm2853207c88.15.2026.12.11.22.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:13:10 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/4] KVM: x86: Reject non-canonical values of IA32_U_CET and IA32_S_CET
Date: Sat, 12 Dec 2026 06:13:00 +0000
Message-ID: <20261212061303.3478504-2-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212061303.3478504-1-youzih27@gmail.com>
References: <20261212061303.3478504-1-youzih27@gmail.com>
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

SDM Vol. 4, Table 2-2 says of the EB_LEG_BITMAP_BASE field (bits
63:12) of IA32_U_CET, which IA32_S_CET shares: "On processors that
support Intel 64 architecture this value cannot represent a
non-canonical address."

kvm_is_valid_u_s_cet() does not check this. With IBT enumerated to the
guest, bits 63:10 are not reserved, so KVM_SET_MSRS accepts a
non-canonical value such as 0x0000800000000000 for both MSRs.

The nested consistency checks use the same helper for vmcs12's
IA32_S_CET fields. SDM Vol. 3C 29.3.1.1 says: "If the 'load CET state'
VM-entry control is 1, the IA32_S_CET field and the
IA32_INTERRUPT_SSP_TABLE_ADDR field must contain canonical addresses."
The guest's IA32_S_CET is not checked for this, so a non-canonical
value passes nested_vmx_check_guest_state() and is left to the
hardware VM-Enter of vmcs02.

Check for a canonical value in kvm_is_valid_u_s_cet(). The check needs
is_noncanonical_msr_address() from x86.h, which includes msrs.h, so
move the helper out of line into msrs.c. The host's IA32_S_CET is
already checked to be canonical when the host address-space size is 1
and to have bits 63:32 clear otherwise, so the common check makes the
host's separate canonical check redundant; drop it. No functional
change for the host state.

Suggested-by: Chao Gao <chao.gao@intel.com>
Fixes: 8b59d0275c96 ("KVM: VMX: Emulate read and write to CET MSRs")
Fixes: 62f7533a6b3a ("KVM: nVMX: Add consistency checks for CET states")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/msrs.c       | 23 +++++++++++++++++++++++
 arch/x86/kvm/msrs.h       | 19 +------------------
 arch/x86/kvm/vmx/nested.c |  9 ++++-----
 3 files changed, 28 insertions(+), 23 deletions(-)

diff --git a/arch/x86/kvm/msrs.c b/arch/x86/kvm/msrs.c
index c58889cf36f5..0312708b145d 100644
--- a/arch/x86/kvm/msrs.c
+++ b/arch/x86/kvm/msrs.c
@@ -709,6 +709,29 @@ bool kvm_msr_allowed(struct kvm_vcpu *vcpu, u32 index, u32 type)
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_msr_allowed);
 
+bool kvm_is_valid_u_s_cet(struct kvm_vcpu *vcpu, u64 data)
+{
+	if (data & CET_US_RESERVED_BITS)
+		return false;
+	if (!guest_cpu_cap_has(vcpu, X86_FEATURE_SHSTK) &&
+	    (data & CET_US_SHSTK_MASK_BITS))
+		return false;
+	if (!guest_cpu_cap_has(vcpu, X86_FEATURE_IBT) &&
+	    (data & CET_US_IBT_MASK_BITS))
+		return false;
+	if (!IS_ALIGNED(CET_US_LEGACY_BITMAP_BASE(data), 4))
+		return false;
+	/* IBT can be suppressed iff the TRACKER isn't WAIT_ENDBR. */
+	if ((data & CET_SUPPRESS) && (data & CET_WAIT_ENDBR))
+		return false;
+	/* EB_LEG_BITMAP_BASE cannot hold a non-canonical address. */
+	if (is_noncanonical_msr_address(data, vcpu))
+		return false;
+
+	return true;
+}
+EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_is_valid_u_s_cet);
+
 /*
  * Write @data into the MSR specified by @index.  Select MSR specific fault
  * checks are bypassed if @host_initiated is %true.
diff --git a/arch/x86/kvm/msrs.h b/arch/x86/kvm/msrs.h
index 7cc182a15b3b..9ff9c8964ab0 100644
--- a/arch/x86/kvm/msrs.h
+++ b/arch/x86/kvm/msrs.h
@@ -133,23 +133,6 @@ int kvm_spec_ctrl_test_value(u64 value);
 #define CET_US_IBT_MASK_BITS		(GENMASK_ULL(5, 2) | GENMASK_ULL(63, 10))
 #define CET_US_LEGACY_BITMAP_BASE(data)	((data) >> 12)
 
-static inline bool kvm_is_valid_u_s_cet(struct kvm_vcpu *vcpu, u64 data)
-{
-	if (data & CET_US_RESERVED_BITS)
-		return false;
-	if (!guest_cpu_cap_has(vcpu, X86_FEATURE_SHSTK) &&
-	    (data & CET_US_SHSTK_MASK_BITS))
-		return false;
-	if (!guest_cpu_cap_has(vcpu, X86_FEATURE_IBT) &&
-	    (data & CET_US_IBT_MASK_BITS))
-		return false;
-	if (!IS_ALIGNED(CET_US_LEGACY_BITMAP_BASE(data), 4))
-		return false;
-	/* IBT can be suppressed iff the TRACKER isn't WAIT_ENDBR. */
-	if ((data & CET_SUPPRESS) && (data & CET_WAIT_ENDBR))
-		return false;
-
-	return true;
-}
+bool kvm_is_valid_u_s_cet(struct kvm_vcpu *vcpu, u64 data);
 
 #endif
diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index d0e09d59c416..b74a8d7e2d2f 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3203,13 +3203,12 @@ static int nested_vmx_check_host_state(struct kvm_vcpu *vcpu,
 			return -EINVAL;
 
 		/*
-		 * IA32_S_CET and SSP must be canonical if the host will
-		 * enter 64-bit mode after VM-exit; otherwise, higher
-		 * 32-bits must be all 0s.
+		 * SSP must be canonical if the host will enter 64-bit mode
+		 * after VM-exit; otherwise, the higher 32 bits of IA32_S_CET
+		 * and SSP must be all 0s.
 		 */
 		if (ia32e) {
-			if (CC(is_noncanonical_msr_address(vmcs12->host_s_cet, vcpu)) ||
-			    CC(is_noncanonical_msr_address(vmcs12->host_ssp, vcpu)))
+			if (CC(is_noncanonical_msr_address(vmcs12->host_ssp, vcpu)))
 				return -EINVAL;
 		} else {
 			if (CC(vmcs12->host_s_cet >> 32) || CC(vmcs12->host_ssp >> 32))
-- 
2.43.0

