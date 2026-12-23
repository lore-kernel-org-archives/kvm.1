Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002624;
	b=qkpjcg1RLi+H5DpzVwL9uEiNbiAUzIYWhjEBdtmET6KfHXj8h8q5cXm2/BEH/c8p95GT
	 H4sncKfhRkjkBa0rpzlrS/k6vNhi4QjR1VdwtdvkMlk5u8DMR3Ru99fjfPhngSZts1C4L
	 51gmqo4c2cXGozwmC38bjIjqfDpXbFq8RcCLIWPD6Jn9NoWbp8NO8EVqQ51urK36BzbUt
	 DAOMO1xdRz2xPK5+DnlAfV66eaRVg3RivHbl7gBJtCeECN/Bg1dtyAF/K4jiu21Bjon9y
	 oq0n8WmOjQOXjIl56oTPxU7sGY7GXqWe8tO5Qrt4+lekqXqdulFHeEmxKKeJLVFXBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iht8gEtTR4bhieRXxtrn+iRvblqXtmj+bWDc031zpzs=;
	b=lqijB33i0lnx4pk+bKzH2LkASj89m2Xmh0qIohK9yKfyPJ/WkJD7SML1LgpYkSOEgG+q
	 4FfldUHAJhA5F2P7oHUyXlEdaQ+qV6wSfPg3zfgqcuPOR+IiHkBxw2XQT0xzwTe9TCwoj
	 mb/8G8i6ktqRSczyVO3GNUcnaUpVHdO1fXLHpbOIa95kcSvu+hDlrKGl3V7gmaw/Qryxu
	 X9mRvIFNZQjgNMI49C2F11bQFBCKrJAHHFQIi9/jgeLWm1TU1lkDG3gmpowxfSaCeu5Ih
	 GX1TY34vhGYCEKWJuEDNX3/b9q/0bsACMNL58EqTdYOfSmaQgeiqZqFCSbtH65mLGXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioM9iulX;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F66606A333
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 05:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F66606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioM9iulX
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so870149a91.0
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 21:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798002624; x=1798607424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iht8gEtTR4bhieRXxtrn+iRvblqXtmj+bWDc031zpzs=;
        b=ioM9iulXKjY8ybAyqqY4S4yjhyz/tN7Evwozgnxj3/2n53fKZr3r8lPSlyAF0a2tYj
         XEhnlQ0jo8ystprSmF8AIEgfSsCsMO2g+WFklJAlnGyOTyatyD70FwARycNBRY3Hbntw
         EX+xYb1hg20cKvnYDF24ktMb4HFTGmKkMj3LJBmLsA+7y2df0+AIYdGfp0Zj96LarCDU
         b4TPY/2lrLmzra8reofM7j+h5+FV7xR5iMGwvCORPog0rk3rWpDCDyw7bAj3l50UiMMP
         ygm/khxBaYipIZJwOLNd7E7xHFtS8XJb8o/RWXYZ2XM2+FKw/pxatuPdlBqcHzwDU6wH
         Ki6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002624; x=1798607424;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iht8gEtTR4bhieRXxtrn+iRvblqXtmj+bWDc031zpzs=;
        b=bECNHypGnWNUwVHVxFDdt+ZcnMv9tKq/VKNaT6ndpqCKY0EqmprKY/R1r17cdzfy7g
         ja4tdXt+qCevSZTntVez0zRyNmAql35HhbDrWLGqcfjf1d+UCTtTifI7WyZijQrWShej
         6lGCW+jOQdfe4a/otFsaDh5GAQhADJ+x2O8aVKnvAZFF770thFXfn1WdHsnCwlOkNkxd
         c4Foooo65jpavL4Rsr0S6SHR9qg3qFiccajtUsql2yAkO87YB336zZNlckAkgLT5TLhY
         gFYldHhb45EmUGiuMuIr58Zf0nScy2/UX9+v/8gDfcC2o2AqiKRmhu4eior35rqZtF51
         179g==
X-Gm-Message-State: AB4q+uHodJ/lUefPlERSpnzhl7M/xutG1n3cVpNIVo0tPDC9PnRcIzDs
	m++ZeTqJyyT3szQAaAS7RDTCtf9Zvvz+yaQZJfN6IGXfnnPvC1D0k1ZK
X-Gm-Gg: AZFdTZd6zjc3BEJM0rga2Gz7M0k0tZdzG/aWoScf6OcUvIwpPir83cQt2Nn9v8Cl8oe
	UxhOmk0JGXV/+hebSdJpJinfdsKUjfp/fVpH9itXdaq9pvOOc1vaSl89XrcmTL0fGf52AA/Iuvy
	8CAEy9TkF0dCsleN25kbMohH6hh9UcQK0hPeHzfglbWqf68J5bXEcIKD4HbgZqwZvUbdUzv8ZOG
	N1ZrRIobvLBzEog8BiPgNsOCUSd5gt7pA/iSbq1QJAw99TgiuzFzZ+Z4L9JPfETHfZNqYSxkxxi
	FYQYQSIp3V1dioWjHWNSQ9KUu580kcCuyP4wl9eMNR+nqP5EGzV8GgGekotdNFrayb1hmrYAQMg
	bQ2TDU5yVu+QuErbLad6ukVf3bK4bxkHoaAf+hemExyzO/pmYurFVmI7jhug6m8yZT6oKWsX+dv
	/hGHKy5DcZiy93RWVbRarQCj4n48rN61vyQnbqQhbiRX7qAskh55RC6plIiCHbEqi1DhzjOx+HW
	8lxOpCABXVxos7Pjf4gwdlqUy625rsGqyVpSHGsTm61EWuRfPXlvLYZbopkTnXL/jjFd01zVAh5
	L1nkHaNLt8IDcMreCEG48qLWmC5Bczn+t7R+q+ma1i3W1eyFoAvkcF0FTxKiqLKZu0jpZGDYDzp
	DIkcKqET7cEvoRBZhjQ==
X-Received: by 2002:a17:90a:4805:b0:3bb:b46f:341d with SMTP id 98e67ed59e1d1-3bbbb481869mr2643135a91.39.1798002623615;
        Tue, 22 Dec 2026 21:10:23 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db76246sm11929871a91.4.2026.12.22.21.10.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 21:10:23 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: maz@kernel.org,
	oupton@kernel.org,
	fuad.tabba@linux.dev
Cc: kvm@vger.kernel.org
Subject: [PATCH] KVM: arm64: vgic-v3: Check VCBPR in VMCR, not in the guest's operand
Date: Wed, 23 Dec 2026 13:10:19 +0800
Message-ID: <20261223051019.72591-1-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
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

__vgic_v3_write_bpr1() is supposed to ignore the write when the guest has
ICC_CTLR_EL1.CBPR set, because BPR1 then aliases BPR0 and is read-only.
It tests ICH_VMCR_EL2_VCBPR in "val", the value the guest is writing to
ICC_BPR1_EL1, rather than in "vmcr", the live ICH_VMCR_EL2:

	u64 val = vcpu_get_reg(vcpu, rt);
	...
	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, val))
		return;

ICC_BPR1_EL1 only defines bits [2:0], so bit 4 of the operand is RES0 and
the test is almost always false: the write is applied even when CBPR is
set.  A guest that does write bit 4 gets the opposite error, with the
write silently dropped while CBPR is clear.

This went in with the conversion to the generated ICH_VMCR_EL2 layout,
which turned

	if (vmcr & ICH_VMCR_CBPR_MASK)

into a FIELD_GET() on the wrong variable.  The sibling accessors were
converted correctly and show the intended split: __vgic_v3_get_bpr1()
reads VCBPR from vmcr, while __vgic_v3_write_ctlr() decodes the guest's
value with ICC_CTLR_EL1_CBPR_MASK.

Only the guest's own virtual CPU interface is affected: while VCBPR is
set, __vgic_v3_get_bpr1() returns min(BPR0 + 1, 7) and never looks at
VBPR1, and the guest can reach any VBPR1 value anyway by clearing CBPR
first.  The 3-bit FIELD_MODIFY() keeps VBPR1 within 0..7 and
__vgic_v3_set_active_priority() normalizes against __vgic_v3_bpr_min(),
so the priority shifts and AP register index stay in range.

Fixes: 4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use generated ICH_VMCR_EL2")
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 arch/arm64/kvm/hyp/vgic-v3-sr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/vgic-v3-sr.c b/arch/arm64/kvm/hyp/vgic-v3-sr.c
index 2dfb5ff9db57..227c078c2e99 100644
--- a/arch/arm64/kvm/hyp/vgic-v3-sr.c
+++ b/arch/arm64/kvm/hyp/vgic-v3-sr.c
@@ -903,7 +903,7 @@ static void __vgic_v3_write_bpr1(struct kvm_vcpu *vcpu, u32 vmcr, int rt)
 	u64 val = vcpu_get_reg(vcpu, rt);
 	u8 bpr_min = __vgic_v3_bpr_min();
 
-	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, val))
+	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, vmcr))
 		return;
 
 	/* Enforce BPR limiting */
-- 
2.43.7

