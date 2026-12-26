Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303207;
	b=kY7ixhd0ptCqvHAxhMRVVQzdWjuZBtBhKtVfFkZwmmscAF934VGf9dh5afy0z+lqGFAg
	 l5Ri/q32gM55e4VHuzH3qivJLvrzWRVeHDtkxV7BgZJ6rbBIZVHs/wuIBro173+0/sULm
	 INSGsomJ7uJ5nilZ55+UlSpxnQLn0Vg0BD4MIG1YlfhLNoHxKGNyqbzNmEZkBMja7iDOf
	 mgwEdVfo7ZoAf2sUyQYfiBKWxJrkK1Bia4cCiZ3uMYYOS+3mbKp8LWjQ/NUGpuigmyBE/
	 +rsV13LzzLy+0gdzFLcv3fnZGT9ETruoxlOPYnCwh/4iieAiQTMNt+ifrctJ21ienFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TSADh2LEYuuoOKlSTIHUgJvN6xOsGElMluDjW9kLKwI=;
	b=BE+VBLs12UxrKWx9Y2hIqEC6MPZhdPpW6mxrvEHhn3GERm+HRB45auT7Oc2w+3zcniiA
	 JjCswIGAlUfOr/yK/0YVUcU24tHgXH9rPtgkNOLFpDJqIolEnmItmgCU9aqKeeVZ9eCqn
	 iP9yQeMVB7p+PsZy3yNAqDhbPvZMxospCvnqwwtqQAyKh7TINn8NhM11qkV+NYOVr98tS
	 FFyiCoUdgtB/zjRL1WQyBetQlS9suNfwQHxdCqq9DZhhu4O7wLSuqUNcRNKNNUAuNJc0w
	 jYP25kH4Gn95uq4lK87UJ0xpmrrhn88+PsO3Bxpf7DDAcmkLWvd/5Bjczp3GwQC/jvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XspguqKk;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0FA606A339
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 16:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0FA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XspguqKk
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-ce41453e99dso1679233a12.1
        for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 08:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303206; x=1798908006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSADh2LEYuuoOKlSTIHUgJvN6xOsGElMluDjW9kLKwI=;
        b=XspguqKktV24wq2sNahrwdv7tdQJ0rpx8R1AMfRjNuO5ZHzDQiifQT+fLOxrqerVCB
         Y6EpX2J/Dfm3UhGVNMXJehDIH8PuuoB455e6ipilbLipp7QZ187wzY483RZw9kpFEvVv
         LspPk/8HJAEu1FSS50BOtVNQ0MDNxyvYW/FiN/oe2AAPkqyeKdLn0t+C9GkSxb+2qbQj
         pe/eszenha8EIqDPPS2owCcqwTkCFK6dtNShz0UjoXE+mnWBgyz6u7/8YftPdru1xGdl
         8zD7BjzbOMyZzDdQOr4WdtkH9GUumJYALRu9T3D56ivI1BuP4UmzRHJ0ayzwv2RFnUBN
         M/lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303206; x=1798908006;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TSADh2LEYuuoOKlSTIHUgJvN6xOsGElMluDjW9kLKwI=;
        b=iP05B17RIbdtZY2CGFM27Hu75koqmUeJeT6Vu76pUVylf/xmTw7NXUyw+FYGBYPzHG
         Xqiq7w4mxR/+7gJYHX1z4veYlsTEBuCqV0Oub5qSzPp8O/KyxtQtRxJLi2Qy/RVG85aS
         dl+Z2f08cigrXxEVIHYpYKo4VXfcjz75LXFAVvpnXBlWvby6FZe06/tAt5ZoRVob+JjS
         6746hY2AKWzDIZ9vmQhUUXCaUoExA3D2evrOj7xAv+dkGVQ+/CyCP2RgOp4UtZcbNgcS
         GJWbGTxkyw1ezMY0xskGPg0qHy6OsF5TUdMyu2BH/wEuPGuplYmH0eCMn1m1qOqyS1l0
         CQNw==
X-Forwarded-Encrypted: i=1; AL+hErHqyUShrgwA4ZqJeU4VHIvIjTt06v1Ii4BNLqpASJhIZnIPzYw6543LXq0gt4RpJqke3nc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgnm9i9/+1n6b5YkNIIln9DaECNMdvt2ny6mdFxXpRv8TIWIlO
	DPzfjMOsLC/CZXaFfxX9Y07JDlDs5J5RXKYWao2PHiRNwN/JHMfr4frJ
X-Gm-Gg: AZFdTZe3UOuosxLU6dc8MP5rBhHfy53vsWSpz8ck7HQpU4Rt79nLlZmuQLzSinL74nM
	Jx1xiQ69et6RCqXE68K58kyEobqchFI52Oh/OElKT8Iw2mgVEgN00LjLiFH/tZaWUuZyloctoNj
	cKvSQYjhbi2sfBvjynl0GaO6+TgNsFbGmKZxzUibiFCtJcijKSpt7URTI2CnH1o4F0S3WYPeWE9
	Btxkx7FijorE/Bg22xk4T2hO3g3Eb1qnyJh+H+j/6Ze5X5Q5/dWX7hIvFtlLjtPxIQmewzpNXKu
	L0De4a5xKq+Zgtqk4HUaFcXS69Rd8PvwRYDDZ2hbU8lr1DBcdVtjIDwYVaJ+0cjUQzy8R+zIQgp
	fAXFMzK/fn7VUcr57aOEuVy0Qf+cKfBOxYyj4pHBnVDkK542CjhzHV/j3QbdXKpzQKU8UklWImi
	fmAozZgPiLnboo3Wo1K9Og7yET1pXwuJOk/nhz7yPsahPiSI9fwgxvtXkplAU7UP1HNyLJsNxgc
	B+2/z/JW/hvhOnam7fE508v/W7gY8VfWwajqbwarRktduTICQH9G/h6EdVeHojVmE7JI10TQ918
	/Flti4I3RtbtmgIVvFBPZ1kkNHpa/j2Uw9JQEd0tJk4pe8qoV9BBeN37OVrd/GY3GvGdJ6DTLwT
	DFvTPTaUa83cYxvOT6lHJrYazAjDX
X-Received: by 2002:a05:6a00:b50:b0:8f2:467b:7aa7 with SMTP id d2e1a72fcca58-8f274d89a5cmr11893111b3a.41.1798303206279;
        Sat, 26 Dec 2026 08:40:06 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16719448b3a.53.2026.12.26.08.40.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:40:06 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/5] KVM: x86: Reject non-canonical values of IA32_U_CET and IA32_S_CET
Date: Sat, 26 Dec 2026 16:39:55 +0000
Message-ID: <20261226164000.766825-2-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226164000.766825-1-youzih27@gmail.com>
References: <20261226164000.766825-1-youzih27@gmail.com>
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
Tested-by: Chao Gao <chao.gao@intel.com>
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

