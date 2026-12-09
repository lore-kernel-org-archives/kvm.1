Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796825581;
	b=aDHT0UWjRpXiuaKqE3dNNe8ifzy2IGrH1u+IW/IGbtgJbkidSbWDFZmeTsuw3tfxNhIO
	 nFC8yforOKqiTjO4T0i1BdQ0mF1b9S8dyYfbDcYGJg6tELCnCz38XH+M8oL0+9TmYVJAC
	 +lCVCnxyxziAPDCPQjtHeCRbXh3wNYQOBZj/QVKVLcWAJMWZTjkDaDY6TsXlsdC+3vdCZ
	 hlrhJm2gLiIRE7sMChmJmM/AY6b+BwqzNOAlB2pgqJ/37UiGXQ8SMyrFhgKw24J6v9Wu1
	 asAIEUScc5HhjLQCKqrZS0KYi5otpCXPO2VkTnsmPb3HK6NGKttGilHbuLZVorRSoHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:
	 MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Q+zekTQ16jFQXtyuWDEcL1a55ZfEfnDeu7MM9C5AfRM=;
	b=qPw/60ErPUjZPlFNI+qnluYxin4nOLrTnVkBHObYLCx5r3CA63L/HGswdEKWrFr3hxrw
	 RV+sKmK7sfscPVvOvxXPwtkIphBoV9pBlnnb+GSPvsiWrDzhHOlfi+pHJWaPR3mvP9S5x
	 ODOUI/S8bSFUXAUV3YiWYRI24a+fYD2r2zXvPtFOSEVEZn6ZXjE4YjxIEQgG49TLIVr2S
	 VkAs/FaGOIP1VtTQF6fUuxC81WrUTVmJjjd+i8dWnDX5OwCaoD7Di+iGrwdDkdnw9XvTM
	 nochKC12kMgzrgRHMTt0ZFpvLfq5fJI/WAS8i77Duhmi0yPFVjOhowrTkBLVRCyNyXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7IxAl8J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA34606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 14:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7IxAl8J
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso664801e87.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 06:13:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796825580; cv=none;
        d=google.com; s=arc-20260327;
        b=NoZU1IRi6WSeLiyU+a3cze21qJWm9QSYGKwD54atpSlGuac1l/ubn16ZV/8HFFbOtZ
         UD4O1d4s13liHhlUi73pbqYdsO/iLRsdwXrucgq73zmJfS+CyM3kv7h7CPwr8WOSaQ7s
         fZILBy5BsJxwsK15NcfZG6RSdeJ7ZaueGjEBVDyaJWkDXWhpeHnd5cXvxsXye1opw/u+
         ZFtHQc7LLnTx/0ho19ugaeQq+lXKF0MURjC6wwr5TLCumbsXAAyXhYelYfbk2WmsG9uB
         E3mOu1iv6RGnRVaLsZAzN9kJgt/UcHAvtSXxxeDcAEWvCwFeinAW4dq/PuLWTSVnar97
         N34Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Q+zekTQ16jFQXtyuWDEcL1a55ZfEfnDeu7MM9C5AfRM=;
        fh=y7e8vpn5c6TiuBQHU3h55JF6+IxdvW9l6MrBTFLxHPQ=;
        b=RIfAjtSi+uuEofPGA45tlDRrU2XdyI/XonWBUVguZAIzlki97G5uNgxEE1EU/VBJee
         AJeU2GSc4a/nq/8yQ8Nflgf/J7LkXznIuDuTAXLesKJ4AgYBHd22PN8OD6z5AngZVvpl
         DWXnzeQw+NkIVEj9paAAUordBtEJXDD3yjHoIkZMi6N9sMeljhU/suwqslKl3yiJVb3A
         M/UtNGKO/LKV386g73fq7t7N4yH0dqkUpWWWLV/48/yMHrl7jr/QjiyLwpDfNwXSXa6J
         4cS3Fbh9w/wSzc5u/Aq0Ej7yn3bBQ47a1TLJ+u57hANVDa3eHdscQc330q7a3YD34q0T
         T9OA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825580; x=1797430380; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q+zekTQ16jFQXtyuWDEcL1a55ZfEfnDeu7MM9C5AfRM=;
        b=v7IxAl8JT+S4slxfzJz2DJgpkqOuhT0SxTf4axR9AJJP0WzpKnFMhOxAVmiLMt1lF/
         33gLCiX9gnpvkDscTdqe6svkeFzdYXdsMQfhneTSr6+Eg3Vs/yqg0RX+jtIfe4ynJGxY
         z4Qzc85Y+R8uvHYAmN49Y/VX0kPCv8H9PZd2y9Ch+qWRIjCE8CA5MYqG6BbizQrmz+S+
         /htY9FAEYHwGLf+KkU/cxrJ7y0fGGKETiUpmWGUPSIXtxWke4KNu7WNb9ffuNej3WoI/
         06sLqeIvJ4G6QEzwXH1L0AcPiKjzndwtnbs33rFv4yjtCr7GPpdawVVRk37SkV0jsPzR
         2b3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825580; x=1797430380;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q+zekTQ16jFQXtyuWDEcL1a55ZfEfnDeu7MM9C5AfRM=;
        b=so036WBPL9kCoesnrbBZUnoDbxeuAAh8FWLOqisdS1IuSuOREtNls8CgmVJXI0o65l
         joo1zWH05ZPjPjpvtG1PR4NOPEimZE7BQkEUojINjfagmaT4nkMlXfcR5yWFye2Q1iJk
         HRBAcuJVqIdb790wdMGHZe/tkWqfW3bXL9FnOK6SI+OhfwBTzkArsQo54B4CmeMzwJvL
         R07yMp12X3es6uAwLQzBNZ6TvhnTvksjR36ok7bQCoLPM3Oc499Fw2GWTGraQMs+bshB
         Nf0Yg9hDKbA9CIuu7BM4P79SA+zrryKn2pCPJkk4t53wTy/D9k6fSb3eJ5JCc0z5FlnG
         TbZQ==
X-Gm-Message-State: AB4q+uG0KA9B9yv2ZmfXtBjBdeVDJW5HN5ZRjxx9TENZZqVr4tkAO6DQ
	wIb0raNkBeeG6Azp7B27HvcE0Nff4kKnCetK+luTNLb5JCxGejUhwazcgMw3BZhjBBkhhNXfizH
	JRNJS5mc9kIGcwlHpBVxz+B+64Qs8H20=
X-Gm-Gg: AZFdTZeEaJH9iD51zyMx/Jv4l3twTOThisEp4fXVrJT1Zj9ynIp9scSjXuUHVxEBGYL
	yqfQmWd+GT4G9pRK8MsatkdM9DLW1JJbeauykQujqZFHT8ZWVv4zQM1QTcqc85UwsLVqxc5YwxI
	AjMw7pAakB+TBN3E6D2HzHn5aY5e6fs7ww2hbX6FIQ4iBwvpcZ1aVLOJyIdmxhBvnbrrlfp9QXc
	DBiNJUAWSySiDDikq+NTDC0663fowKuacMYCRQlSnKtPDbzV1/r9BiYZdQEgZCS+oySBpUSL71W
	fTrre1ESJpY6x1IIf+xWpNmj70AjMVxulZx2pXTL9WvXIJ3k4GFhGm3kK7RF1k3pFXpAdTuwDlC
	4SmOmlt/wdSJ1AySSt3QjN1Vw+gip1t4vOQpvEACf0fRAaqQkK6QN
X-Received: by 2002:a05:6512:6ca:b0:5bf:f5a3:9a1d with SMTP id
 2adb3069b0e04-5c3b4a208b3mr728743e87.7.1796825579297; Wed, 09 Dec 2026
 06:12:59 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 06:12:58 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 06:08:17 -0800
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
Date: Wed, 9 Dec 2026 06:12:58 -0800
X-Gm-Features: Aa3M54pXDTzOa1OrQwtkfBoxgfTDOCdsyNZHicBuEN4Od5HTWLC9sxlvkHhXTBg
Message-ID: <CAAX1dv7Rsn0rQCb636rBr3qM5EVvnzbL2k4a8cWEuy74-PJhVw@mail.gmail.com>
Subject: [PATCH v2] KVM: x86: Skip kvm_mmu_new_pgd() in kvm_set_cr3() under
 nested TDP
To: seanjc@google.com, pbonzini@redhat.com
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Zhuoqian Lyu <nishikinor@gmail.com>

Skip kvm_mmu_new_pgd() in kvm_set_cr3() when mmu_is_nested(vcpu) is
true, and instead request KVM_REQ_LOAD_MMU_PGD so svm_load_mmu_pgd() /
vmx_load_mmu_pgd() still load the updated vcpu->arch.cr3 into hardware
without touching guest_mmu.root.  Shadow-on-shadow nested paging (when
L1 does not enable nested TDP) uses root_mmu (mmu_is_nested(vcpu) ==
false) and continues to invoke kvm_mmu_new_pgd() as before.

When an L2 guest runs with nested TDP (Nested NPT or Nested EPT),
vcpu->arch.mmu points to vcpu->arch.guest_mmu (mmu_is_nested(vcpu) is
true), whose root.pgd and prev_roots[].pgd cache L1's nested_cr3 or
EPTP rather than L2's stage-1 CR3.  While nested_svm_load_cr3() and
nested_vmx_load_cr3() skip kvm_mmu_new_pgd() when nested TDP is
enabled, kvm_set_cr3() calls kvm_mmu_new_pgd(vcpu, cr3) unconditionally
whenever CR3 changes.

If L2 triggers kvm_set_cr3() while nested TDP is active, L2's CR3 value
is passed to fast_pgd_switch() on vcpu->arch.guest_mmu.  On a cache
miss this unnecessarily evicts and reloads guest_mmu.root; on a match
in guest_mmu.prev_roots[], KVM can switch guest_mmu.root.hpa to a
different cached Shadow NPT/EPT root and subsequently link shadow pages
against a mismatched root on nested TDP faults.

The issue was identified using an AI-assisted static audit (Google
Antigravity / Gemini) focused on state transitions and invariant
violations, and manually verified against the kernel source.

Fixes: 50c28f21d045 ("kvm: x86: Use fast CR3 switch for nested VMX")
Cc: stable@vger.kernel.org
Signed-off-by: Zhuoqian Lyu <nishikinor@gmail.com>
---
Changes since v1:
- Request KVM_REQ_LOAD_MMU_PGD when mmu_is_nested(vcpu) is true so
  svm_load_mmu_pgd() / vmx_load_mmu_pgd() still load the updated
  vcpu->arch.cr3 into vmcb->save.cr3 / vmcs.GUEST_CR3 for non-PAE L2
  CR3 updates (caught by Sashiko AI review).
- Add in-body From: header matching Signed-off-by:.
- Move tool-assistance disclosure into the commit changelog per
  Documentation/process/generated-content.rst, lead the changelog with
  the actual change per Documentation/process/maintainer-kvm-x86.rst,
  and keep the public description focused on the bug and fix per
  Documentation/process/security-bugs.rst.
- v1: https://lore.kernel.org/kvm/CAAX1dv7OV0uKf1QkOveTaa1Ozf-QgEPKZJWPtsvg4T5X+rh1dg@mail.gmail.com/

Notes:
- Build & style verification: v2 built cleanly with W=1 and
  CONFIG_KVM_WERROR=y (CONFIG_KVM_AMD=m, CONFIG_KVM_INTEL=m,
  CONFIG_KVM_SMM=y, CONFIG_KVM_XEN=y, CONFIG_KVM_PROVE_MMU=y) on Linux
  7.4.0-rc6+ (b83b037f934e), passed checkpatch.pl --strict, and passed
  git apply --check on both mainline and kvm-x86/next.
- Runtime verification on Linux 7.4.0-rc6+ (b83b037f934e, AMD SVM under
  WSL2/Hyper-V with kvm_amd nested=1 npt=1, CONFIG_KVM_PROVE_MMU=y;
  Intel VMX hardware was not available):
  * KVM selftests: all 12 tested upstream nested SVM/TDP selftests
    passed (svm_nested_soft_inject_test, svm_nested_efer_test,
    svm_nested_shutdown_test, svm_vmcall_test, svm_int_ctl_test,
    svm_nested_pat_test [L1 nested NPT enabled & disabled],
    nested_tdp_fault_test, nested_invalid_cr3_test,
    nested_dirty_log_test [L1 nested TDP enabled & disabled],
    nested_exceptions_test, nested_vmsave_vmload_test, and
    nested_emulation_test).
  * kvm-unit-tests: svm_npt (138 tests, 3 skipped), svm_pause_filter,
    access, emulator, realmode, eventinj, idt_test, pcid-enabled,
    sieve, rmap_chain, vmexit_cr0_wp, and vmexit_cr4_pge all passed
    (access and realmode also passed with kvm_amd npt=0).  Full
    functional svm (416 tests) and svm_no_npt (403 tests) runs
    (excluding the 3 latency benchmarks that time out under nested
    Hyper-V), svm_unsupported_instruction_intercept_test, pcid-disabled,
    and emulator (with kvm_amd npt=0) produced identical results to
    unpatched 7.4.0-rc6+ (only pre-existing Hyper-V nested
    LBR/INVPCID/virq/smsw failures, zero regressions and no kernel or
    KVM_PROVE_MMU warnings in dmesg).
  * Targeted single-L2 emulated non-PAE CR3 write check under L1 nested
    NPT (observed with ftrace):
    - Unpatched: kvm_set_cr3() triggered kvm_mmu_new_pgd() followed by
      an unnecessary MMU root eviction and reload.
    - v1: kvm_mmu_new_pgd() was skipped, but svm_load_mmu_pgd() was not
      invoked prior to VMRUN and the L2 CR3 update was dropped (FAIL).
    - v2: kvm_mmu_new_pgd() and the unnecessary MMU root reload were
      avoided, while KVM_REQ_LOAD_MMU_PGD triggered svm_load_mmu_pgd()
      and loaded the updated CR3 into hardware (PASS).
  * The potential Shadow NPT corruption was identified through source
    inspection but has not been reproduced at runtime.  The targeted
    test confirms the unnecessary MMU root reload and validates the
    fix on AMD SVM.

 arch/x86/kvm/regs.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/regs.c b/arch/x86/kvm/regs.c
index 3621f1a47..ee46b16fc 100644
--- a/arch/x86/kvm/regs.c
+++ b/arch/x86/kvm/regs.c
@@ -336,8 +336,12 @@ int kvm_set_cr3(struct kvm_vcpu *vcpu, unsigned long cr3)
 	if (is_pae_paging(vcpu) && !load_pdptrs(vcpu, cr3))
 		return 1;

-	if (cr3 != kvm_read_cr3(vcpu))
-		kvm_mmu_new_pgd(vcpu, cr3);
+	if (cr3 != kvm_read_cr3(vcpu)) {
+		if (!mmu_is_nested(vcpu))
+			kvm_mmu_new_pgd(vcpu, cr3);
+		else
+			kvm_make_request(KVM_REQ_LOAD_MMU_PGD, vcpu);
+	}

 	vcpu->arch.cr3 = cr3;
 	kvm_register_mark_dirty(vcpu, VCPU_REG_CR3);

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.43.0
