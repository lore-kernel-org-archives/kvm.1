Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756785;
	b=a6THd1SzTPhA86LyqcHDGZPROaM51O1ix+DLcEBSftPxB7UZL/tpqvhX/M3Sd7Z9mKQy
	 IPo9CP1soTSHYsDm/GkbWfxYCVos/JgVdH4sYU8ss98iHfZK+kZpfapH1q1KEO3qLM+EQ
	 bAptSSFhxlHq+bn6ghTIlSd3xKtxD5B3tXaeYtsUSLKmrL1D27One+96uO43xfTe7Nd0n
	 co9ctghn4wngpDgR9w0BAAe4SOBce2jgkMFpEVU2tfrtRDbSrCNWzc1KU8k5LBxeKKwBJ
	 +geGzsrUqWa14ukZiR91CeZd4b5t11esdnwDdOYKTZhqfwhrgI2oD3Ngmcbvpx34laA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:
	 MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=rZ+OuVnj9/2S6dkarkO9LKiU0O3PZhf/GuPBvrjQP6k=;
	b=EM5ec9OzGi3qvXAG9I2a+i2DzDXwuICrdKkhR7aNaG3fU0Sxm2P/CCRHufR6r+21QKsu
	 GdG/Ru74BW9XS1mdnANjKBnF8ZrCnXRrt1sHFyxPvqhFdSasBSgrUf1l456wWD5XzVrFr
	 k82+iiEgkD3JcmMKJWklTOZhVDMQ4Zrk1qRbRb/G0abWQyB0EJu0usAYE/boFfN/DXSiV
	 k5Prlw0xLuTBp+cRl+4xjtQzn4UOy5LwfnYLHOawSFGONPMKH/Ke55pLea+X9hpLObNXP
	 7345YFDg+mA11H8agfaTKVvMJadnA1kScAkyH2AgeJfcOLS3UyMTzMXin7YmRJ2vTyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cllR3GS3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E5C606A69C
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 19:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E5C606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cllR3GS3
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so2095967a12.1
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 11:06:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796756783; cv=none;
        d=google.com; s=arc-20260327;
        b=cxd1lxB+a9jGBrnNosTetngizSC2BTZVkoAjC6gkpMcqMC8j2REzwkL+V3zkfRXcZL
         AFGo2wVyP4Akj5MFOep6J5W9L9mMIR9tNswH/3fO4a+LxfErjf8sUvOGUiRege0GYJVq
         599SahhSbXItf/L90UNPWMN4+53iWAsv3wHUH7neIDp6yw3YnemEEq9Hn2nJJn+l2Lca
         lOZ6uHpP7Xt2mc1JRLq9BK9bvm5e1lqBFTWc0aaxPR7pPgQT+raPL+0TVyow/Q2nd6+y
         eJqx2tjxOvatqihFJd3eGSg543ZIfEKXgfVvrE7xjGoCTyJPaywU9+eiLV12RscPTUzm
         HVVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=rZ+OuVnj9/2S6dkarkO9LKiU0O3PZhf/GuPBvrjQP6k=;
        fh=y7e8vpn5c6TiuBQHU3h55JF6+IxdvW9l6MrBTFLxHPQ=;
        b=ERipUq/FnEHLnU+19CSrOnk05Cupxp3gbuUSPerD3ATN3qFRQLS/o+Egve8OGLXun2
         QfAIRYLsK0C5JLe5V6Bc3OiHjN6HUXZB1lycIEykusLNuaM+LWXrfpeLp4fmUSPQLBA+
         EConPIqWbM5Bvxva6uTFVkyTKrrq03NNLmEqZffHJtVbi7fyWmIPZRJ7LL/Y+cQiwwae
         kqmlIjdt83nv9OX11qfy/xfeB6nstaxdSpnHWixvoCUdsWIjF0HXFfEBx2nBfk5G1Z2n
         1dOZTrPlAqNW8EKxcsXyBI3N4foiJkhvyyI4YvpA230q3na9iS7XBYxMotZhx/Pga0KE
         qF4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756783; x=1797361583; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rZ+OuVnj9/2S6dkarkO9LKiU0O3PZhf/GuPBvrjQP6k=;
        b=cllR3GS3e+O1Y36h2F7nmkbJDpHApvlE3Yaak/Xec0ouX3B2I+hCMQ/zXpC2Yq/dKS
         QdskOAV9R7UOjRU2G+NSfo7Oqq0GvZElHf6eYXCbOFFJaNji+rw9T0/q8Ujgdu6f063x
         mCDVN1fwY2uKS+rBIHDnudrlR4PglCsZ73P8pWmnVIL3qq0sCareQNuPQLmLpCrpUqwp
         CZwfKmvlPsvw36fzb6w3/2ju/AhG1/zyIrTmrA6arsDsaPxv/qS70rtnGprnJzI9dfdD
         6uTbOJg5iNH80dDTvtxI1P9ne1gEpPphu9dlDhxNTw28t7FxLQlOClrCCgI2tUnaZLnm
         kyBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756783; x=1797361583;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rZ+OuVnj9/2S6dkarkO9LKiU0O3PZhf/GuPBvrjQP6k=;
        b=wZX5zCBOfQutgEaLp6IQOZt/KsuoWhZXgFUg3v3rdFd4meRSwjUkyjBgqPnicSujkZ
         6cKRkzQpRd6QoxKbHeRjkUHp24/juDOmkITVFv4cQFGMHQjBX1CjB/CZIZyecAl0DOtn
         GOxOIgKjj1K1q+dUCFMPgXnnzQCXU4LZzlT3+O3eTN3FMaiqtTn8WIfZsf7Ce/9Luznt
         E5BLMgTPKwGx8ssBMOuDO2q+RJqHA9+RmxxA3IWCC6el4pvwjPUhJl8NSGl/cl8wXxfR
         qkIJShALs1rGN1alk2Z25tK+Fqcy2Fa6/nWV/KnYcvhxHcrNzq4bjW1GYTF59J0WnumI
         Ztgw==
X-Gm-Message-State: AB4q+uGA+Toosadq4Mns/riv3RfK2+4e2q48EQfRegwbtZ02sti2R10I
	rsvCav+0UBrijhTy7JFAKeihKmffR8VzJL6nqNVSjW4W3bzJxn3yF4/uulgjgEv4x4pb9EGAsB9
	BCwHUnoF9IUQQBm1WljAbX1nfWa+BIyLHTKWP43OwasXa
X-Gm-Gg: AZFdTZenhBGzAAjY9Cedgy9nys8g8rWs+GnoDnHqHhSMMZyEwUS3sYWDSzdBKsjWvDE
	mbHHz2x78ZYC74V3SQThs86uw0sTKKZKCRnw2ReYyk+j8TNPUNOvhPA97bPnPNezF7nNybwEAah
	718KZjAEYC5GLvfI+JeSvjIAqxKgMlpIuJTsiH9FGNt2j+4HrIxAvUeN5rLSFE8Msh6pmlhY/84
	hC1YOekZ3GvwMkRZeTS/nPcX/mlqRp7p7CXVy//w+FHe0UP3n58K/g6Obgd/EwybrRUx00ur/5+
	euRI+VlNQCQFvf+Mxb3P7zhDMhBJ9UhYjd5Qlxze+H3KN83Adav8aif8zIOBmPSDIIOpzcDla7g
	7oQ4aXNY5VvAR1onZtczjiip6NI+UZzvp8yuRd5NuGBSQews4T/fB
X-Received: by 2002:aa7:c609:0:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bd69d2c460mr1877727a12.5.1796756782656; Tue, 08 Dec 2026
 11:06:22 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 11:06:21 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 11:06:04 -0800
From: nishikinor@gmail.com
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 11:06:21 -0800
X-Gm-Features: Aa3M54rMG3Umz7hnyy-dlXARQWP9G2zmoi6ek1qp5ZNNDLuiXHYUkqHgC5ytW7Q
Message-ID: <CAAX1dv7OV0uKf1QkOveTaa1Ozf-QgEPKZJWPtsvg4T5X+rh1dg@mail.gmail.com>
Subject: [PATCH] KVM: x86: Skip kvm_mmu_new_pgd() in kvm_set_cr3() under
 nested TDP
To: seanjc@google.com, pbonzini@redhat.com
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When an L2 guest runs with nested TDP (Nested NPT or Nested EPT),
vcpu->arch.mmu points to vcpu->arch.guest_mmu (mmu_is_nested(vcpu) is
true), whose root.pgd and prev_roots[].pgd cache L1's nested_cr3 or
EPTP rather than L2's stage-1 CR3.

While nested_svm_load_cr3() and nested_vmx_load_cr3() properly skip
kvm_mmu_new_pgd() when nested TDP is enabled, kvm_set_cr3() calls
kvm_mmu_new_pgd(vcpu, cr3) unconditionally whenever CR3 changes.

If L2 triggers kvm_set_cr3() while nested TDP is active (e.g., via an
L0-emulated 32-bit task switch or CR3 write), L2's CR3 value is passed
as the lookup key to fast_pgd_switch() on vcpu->arch.guest_mmu.  A
match against guest_mmu.prev_roots[] switches guest_mmu.root.hpa (and
on VM-Enter, hardware nested_cr3 / EPTP) to a different cached Shadow
NPT/EPT root without reloading L1's actual nested_cr3 / EPTP.  In
addition to executing with the wrong stage-2 root, a subsequent NPF
walks L1's active NPT/EPT via kvm_mmu_get_guest_pgd() while linking
child shadow pages into the mismatched guest_mmu.root.hpa via
__link_shadow_page(), persistently corrupting that cached root.

Skip kvm_mmu_new_pgd() in kvm_set_cr3() when mmu_is_nested(vcpu) is
true.  Shadow-on-shadow nested paging (nested TDP disabled) uses
root_mmu (mmu_is_nested(vcpu) == false) and continues to invoke
kvm_mmu_new_pgd() as before.

Fixes: 50c28f21d045 ("kvm: x86: Use fast CR3 switch for nested VMX")
Cc: stable@vger.kernel.org
Signed-off-by: Zhuoqian Lyu <nishikinor@gmail.com>
---
Notes:
- Per Documentation/process/security-bugs.rst and
  Documentation/process/generated-content.rst, this issue was
  identified during an AI-assisted static code audit (Google
  Antigravity / Gemini) of arch/x86/kvm/ and manually verified
  line-by-line against the kernel source; therefore it is submitted
  publicly with the fix only and without an exploit or reproducer.
- No standalone reproducer was built.  The fix was compiled (zero
  warnings) and regression-tested on bare-metal AMD EPYC 7313P running
  Linux 7.4.0-rc6+ (36727e33dc6a7655d52370afb22696a0b418d70c) with
  kvm_amd nested=1 npt=1.  The following KVM selftests passed:
    svm_nested_soft_inject_test
    svm_nested_efer_test
    svm_nested_shutdown_test
    svm_vmcall_test
    nested_tdp_fault_test
    nested_invalid_cr3_test
    nested_dirty_log_test (Nested TDP disabled & enabled)

 arch/x86/kvm/regs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/regs.c b/arch/x86/kvm/regs.c
index 3621f1a47..a71d33ff0 100644
--- a/arch/x86/kvm/regs.c
+++ b/arch/x86/kvm/regs.c
@@ -336,7 +336,7 @@ int kvm_set_cr3(struct kvm_vcpu *vcpu, unsigned long cr3)
 	if (is_pae_paging(vcpu) && !load_pdptrs(vcpu, cr3))
 		return 1;

-	if (cr3 != kvm_read_cr3(vcpu))
+	if (cr3 != kvm_read_cr3(vcpu) && !mmu_is_nested(vcpu))
 		kvm_mmu_new_pgd(vcpu, cr3);

 	vcpu->arch.cr3 = cr3;

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.43.0
