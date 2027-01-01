Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762772;
	b=4CCf23rH/s9TbvRZaOuDVRs+XFYDT123AxeqJySByLZXT3iUuptOe1tj8GV0ROcL/tFS
	 PgwfplWPqYCOsZuh4sNU8MUGKNNZk4syfMWGA/DX8u3R0pW7tNNl97ub35XOujq2C1bRq
	 FogmHYhILn5sqc+sLxSfW13QOCVGdbtmrGOB5NAKtU3tmmpgDe0vLryzVL0tFrXtkR4lj
	 qI+RS0TC6DJ6d3AMa43owsAXLcKW6S3GDqzT2DgiEd4T5JvUYgeCkNIK6dAz3ye/z++5R
	 U+JN9/uAJA970SyWkCxbdNsCk2duJYrUa4+8RlilB0lTEd6G2exWNbKuyc8tohryiCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=V/u75PmFeO13dcDpzcygw5PxS0JvN3G9UFrd+ie9J5c=;
	b=sjYPUrvslIZoNiQ6iQN+NUaUBDfrW5oaLXky6d+Eaawxf5lZRLE81b2Xy9XrWFCXj88J
	 TLSk/y90o9AiLsgHHWnIFNAVx7y53WLBuLOjyTpWScRsjyeSPRmhSQ1/jKsAi6khlVilv
	 ft593UB2XxgPIdTYT7IKStFgMlhb2tMzV0ds6Dg9o8/kDrGdpfqu5sqY2BqAktk7iw3xo
	 wJluYsM3nTGqzb4cpmnHhkNNn8TJv0kLoL06DHUevvSWZ/1cp6LFbxCxb81+elKDYeepW
	 INRKaayEcepEEocQjKgIEPRQ+FYCAF73dDOBeYW6gxU1QadCyNLZ0q0QYJFErNC9DWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyw71tj0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17ED3606A683
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 00:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17ED3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyw71tj0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso64298565e9.1
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 16:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762770; x=1799367570; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V/u75PmFeO13dcDpzcygw5PxS0JvN3G9UFrd+ie9J5c=;
        b=jyw71tj0iTCjYRFwPlzTfKHDoYUoIHWaYMgIW7Q7KUTN65vxSmsq2smWJyXq/ccHuS
         V99XcZ7E6PYJ3BPvecj/4ddOD8EU4ZpkYM8t5UmQjJDv6/BocmqIR4vthhzV8s0hYPmn
         zQGhMwhz2l/EkqZLS1u4oS677hxfU/exDKo2tUhHVYu9ZMCRU5IpoQ8e6gkitXYbNtFd
         TXc+4UjwQJGLW9KJhse3azbMsXP5JjWl3hk1ABx+MzAvWx21qFEKgYyHAYFeb+kD5FFE
         eisPDM4Sf98F7r4tqUoO969Ov18nJwLtZJXuapJpwWZIrDDKoy7l5wruAGU53MjciVml
         9sRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762770; x=1799367570;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=V/u75PmFeO13dcDpzcygw5PxS0JvN3G9UFrd+ie9J5c=;
        b=a73VbN7ZV00tNj64vTyAjsDKk4N3pBTDNkR5CYZ8qiFmoC8HdFccGv6tYo643vR5ap
         n9hGfrt0wSUVscNTa/eZR8WuYGAROwHheAaEbRs9AwaPCdk3B/cBHhWERwybTu2IZ6gk
         RzE6V3+XBlsBJzlU3B5tYfEUIqXRoqOQ+1XpIyU9y9DUSDoULi0xnwYRZ5syLxyp4Ur2
         4FPzK3PkTLsnhCBrvVeTmjCmDzRYb5MdP7oJv1u7umoGkL54PVXStGAps3IrdLLirFMC
         ScDvUU23ir6nu59FCey9FoNkzG851V1qfNA6/izY1dbgaMjp4lQgh9a+oM0//sS70CEN
         MiaA==
X-Forwarded-Encrypted: i=1; AL+hErHCdd33DgIADR2VHK8yDXv5/R1HGIIZ9cc2ZP4XKZ6sSH8ME71c1eST2jg8ficwxsIZ99A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe3VZnhYN4jrZFk6ulJhRH6WF+U7sy3NVzV1eWMfAtlI6Au32f
	lZwor/OfGM53wTVA0lH4MxK8XJAerc9Zaz2ye1/WJlOTHROW2XUaReOJ
X-Gm-Gg: AZFdTZdiyhNa/XnURfu749fuUnspYRup5lf8BdXWUjiNIAIFg4UsGuTnsHTiUMwJc28
	aFiadNkPVXFLCJN90qvSzw7rxJ/owHZOsHIVHQgzZrM1UANpZ+QRzYwmNjySHaF7n6BGTZcYBJ0
	BxnezbTeuT66DIjqGLhyWWpsERYn6PGCx4HuD3YwdPmnSk1hFN/V7wepF4vRdjifk/cCfVEpc7z
	lu64fLXJoZ4QsJ6PYQZ8LKH2y/H9Nvw+CTReyAr7DNfeMwGlDtRFeJuJsqj5ZMLFw2n1zonGvtf
	jjWHb3fBJHuCUqZ0xatUe3CjHXEvwPtREFQEb5TUOYss1S4L+R7bRqe2DbH4hIN9AVIsQFndB5b
	zHhgBR66uK95FUfyGrrBJ6AG2C+gfBoSkCgtFrk+F3sk0LxBVWe7WPaiPDlKNpWHw3DKC6ljol7
	y5tl7jVUy7X2yRYp2BxDYLQZuEsL7qqJosqY7WmAP8ot2zCZRHsbfGoAbhQQNYX+dSQyh6pifGI
	W8SozCiE0bFw90q6APG0IINDMdR/nRwIBfqawtVgbSAaqOqkZ/gr1Yu/NoPXFwuBm1wEYED/NhV
	HTydznnMKYx1K4LLtuomdhr4cWmTtBzJUfhpOQ/FxXNgEK+lMrBo8L1y+A==
X-Received: by 2002:a05:600c:4e53:b0:4bd:8449:790b with SMTP id 5b1f17b1804b1-4bdcf8be8c4mr474855265e9.5.1798762770465;
        Thu, 31 Dec 2026 16:19:30 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm826375655e9.12.2026.12.31.16.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:19:30 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:24 +0300
Subject: [PATCH] KVM: nSVM: Derive L2's EFER.LMA from EFER.LME and CR0.PG
 on VMRUN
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
Message-Id: <20270101-kvm-nsvm-efer-lma-v1-1-870b3b577980@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2ND3eyyXN28YiCRmpZapJuTm6ibamJsbm6ZYmyckpyoBNRXUJSallk
 BNjM6FsIvLk3KSk0uARmkVFsLACWjeIt1AAAA
X-Change-ID: 20261231-kvm-nsvm-efer-lma-e43779d33dca
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762769; l=3461;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=omOlPUPIxUjWvRkmWxaOune0QRhWqmIpAQfUCvhg/rU=;
 b=HX1x37ePfwqKltfKH8QupGngUtqLySt8YPxiQxci6Dkh/BpvmQzHaK2OKCqqYGNlERWQ5rWra
 sf+KSzQnP8lDS7CWkuugEc4+LLd0BpdfCygk1WhZ+sAMbeYHk5GFWGN
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

VMRUN ignores EFER.LMA in the VMCB save area, and nested_vmcb_check_save()
accordingly doesn't check it against EFER.LME and CR0.PG.
nested_vmcb02_prepare_save() only clears EFER.LMA when EFER.LME is clear
and otherwise relies on svm_set_cr0() to fix it up. But svm_set_cr0() only
updates EFER.LMA when CR0.PG changes, and L1 is always paging when it
executes VMRUN. So if vmcb12 has EFER.LME=1, EFER.LMA=0, CR0.PG=1 and
CR4.PAE=1, vcpu->arch.efer ends up with EFER.LMA clear even though
EFER.LME, CR0.PG and CR4.PAE are all set.

Since commit a9ec87610ccf ("KVM: x86: Recompute EFER.LMA instead of
inheriting the current value on EFER writes"), the next EFER write that
KVM handles for L2, e.g. a WRMSR to EFER that L1 doesn't intercept or
KVM_SET_MSRS from userspace, recomputes EFER.LMA and hits the
WARN_ON_ONCE() in set_efer(). The stale value also feeds is_long_mode()
and the MMU role until then.

Do what VMRUN does and derive EFER.LMA from EFER.LME and CR0.PG instead.
nested_vmcb_check_save() already guarantees CR4.PAE when both are set.
This also covers the opposite case of a stale EFER.LMA=1 with CR0.PG=0
in vmcb12.

Fixes: a9ec87610ccf ("KVM: x86: Recompute EFER.LMA instead of inheriting the current value on EFER writes")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-182134@kernel.org/
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Sashiko flagged this path in its review of the EFER.LMA series. On v1
Sean replied that this looks like a KVM bug and that the WARN should stay
and the underlying bug be fixed; on v2 he doubted the reports were
reachable. As far as I can tell L1 only needs to run L2 with
EFER.LME=1, EFER.LMA=0, CR0.PG=1, CR4.PAE=1 in vmcb12, which
nested_vmcb_check_save() accepts, and not intercept EFER writes. I
didn't find a fix on the list or in kvm-x86/next, so here is one for
the VMRUN path.

The same reports also describe L1's EFER restored from vmcb01 on

"KVM: nSVM: Check validity of vmcs01 save area copied from SMRAM on RSM"
series touches the RSM side.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64. Not tested on AMD hardware, and no reproducer was run.
---
 arch/x86/kvm/svm/nested.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 81d768ec82..c161bb84c7 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -784,8 +784,15 @@ static void nested_vmcb02_prepare_save(struct vcpu_svm *svm)
 
 	kvm_set_rflags(vcpu, save->rflags | X86_EFLAGS_FIXED);
 
-	/* SVM ignores EFER.LMA if EFER.LME=0 (instead of failing VMRUN). */
-	if (!(svm->nested.save.efer & EFER_LME))
+	/*
+	 * VMRUN ignores EFER.LMA in the VMCB and derives it from EFER.LME and
+	 * CR0.PG.  Do the same here: svm_set_cr0() only updates EFER.LMA when
+	 * CR0.PG changes, and L1 is already paging when it executes VMRUN.
+	 */
+	if ((svm->nested.save.efer & EFER_LME) &&
+	    (svm->nested.save.cr0 & X86_CR0_PG))
+		svm->nested.save.efer |= EFER_LMA;
+	else
 		svm->nested.save.efer &= ~EFER_LMA;
 
 	svm_set_efer(vcpu, svm->nested.save.efer);

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-kvm-nsvm-efer-lma-e43779d33dca

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

