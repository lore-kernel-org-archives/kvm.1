Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118717;
	b=UyQKW6YcA6ByZVwm0K4z1egohiiPttVkNEhFdKFmy6wdMv7FqiPYhaagTfVhWCHPV9W8
	 bpchsGLCWCpqnyF/szSe20JrAaeuaj0/PrDTtnCCYDvfyDFN6J4fQHVbqDt7/OyTom1jZ
	 qUpDhwrNMweJ2Ccge3k6ZGvQ3i4stu1qrAxLUQD5EaFWTr1Vm59lh0YUmC46PXbZIV2iY
	 sTRhDHjUS1dv/dhITr2ZPZ6ds2/s43XM99cD/z5wwGuLrhGtGBt02t0GhCD50MAv9sGiU
	 0LpOXmDqSVmF0MrJ1QYSnKfEG+8bAr+IeDxSi469zjug5uB5frf8xp1isctLQYMPdFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vXz0TfKCP5AXMWnTaeYly0BVshn6Ztu4ZTufaJB468w=;
	b=yy3Ce1He5dI6Jysgu76qOHscjQO5hNAndKIHfveaxRxY0Pdye1+Ia2XpDsZwdcYsW76K
	 oNyC8/n497db1WdY0Iph43XNmTceWzgOiNUITtp5bjBWwtyalMEmUNKRKLklC/X4pGi43
	 minaF84zODovjGJKhGAk09B+HjEc6OkYWE1mIx5KlLcqq/kS/Vrc7CfKmSqLdYwMo8WBs
	 GIpSV1D6lM64zIIHNHjaVpoRVSpmNho5RSjX3OblMuJaPBt7mxSPge7D3p3v0lYAT7uQ/
	 a1gPAF+MmUxikZBCO/sByh2uRbw8suv3u1jaV3zlSF1sOlNb3JYWmT04ko+ZZVKluDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzRMsYvR;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E22D606A32E
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 23:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E22D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzRMsYvR
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1399614b3a.3
        for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 15:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118715; x=1797723515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vXz0TfKCP5AXMWnTaeYly0BVshn6Ztu4ZTufaJB468w=;
        b=GzRMsYvREa9ZHhEtGCjrXZRMqB7biuWDpCGBNeVts0YG4c9giiendIrxgmjH5cF6SN
         UtGIFd9LXkJ1y/pCGU8/YtF+jD4yn/qSzkpwmpWcVhy0NaqRf6sJhXe9Gz1sjTIbXOqH
         QClPZdIbjG+ZhJooYZshL+d2w+Ss1Zjx/5jAB2aGjHDWQXmBRNgJtok9p5QCdqDPOL8l
         0t3/nmzaO3Er9YzrNZMRAwVrZa9QvctSmtf+TA5BMPYXZrZe0EJlEMxbLcNXzNgY7UAG
         UBLKsQVfu2hlgz/J0mqeVHOd2pSMnrR5ioAs094iQZNxhSVuMEqzgGvf6AUDpP2J3vCY
         yd0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118715; x=1797723515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXz0TfKCP5AXMWnTaeYly0BVshn6Ztu4ZTufaJB468w=;
        b=WuhGjGQtM5GoL64Vlf2XLIlUUo/Iw0rz9BiAuxqsZYeV7mO9zh9eqWq97u7M9SA/rc
         Wsqsi2KK19glZ8B52VpP2tIdDkWqRefrGLrIID4HI9jwK4ir09Snr56wgo9yQlPdqVBj
         0PQDtKCX0JWgIL7Plw2F1FggOcdAMMV1+N6dkV4Iu/4eaBMpfsrXDSsJCroOGXahKFmV
         4CmmDMPXvUzrq/OssIQ7Vfol8vjR2XLb+iHnXmrwMJsGaUStUrFue6l+uyZhy9ZvH7TZ
         urnvCINN5TA60MWcVbr2U8skvYN1FEHGCvEwCHuvJ40wHAxZf2+pp2FpyREvrrIc7enO
         Z9Gg==
X-Forwarded-Encrypted: i=1; AL+hErHaMslk+RCJ0gIfFH3xoITQWai6cJ030nGCwAByFN3VJy6f8zDuOsdVn0PBBQ/W+hiLVPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJObDZ38tuQNnqYRTm5h3iUBdCoHL8kZadfO0z7i7ptH7wXaoW
	x/CaFOHak47pXDmPrD7cO+k+zX3MTlrUN2GamGSFj9plxwIb1OB9vGzN
X-Gm-Gg: AZFdTZfGxFjNyzE2DOxWeDyadcp/WGlWHVca3B1Hr1HIpJ1zqef1hhCo1XHbppXXCkX
	E+k3+1fawzfKWKZUWhcnH6kFnKf3igonvVssrCj6VFqmoSULclia4iNEJqyIq5MfZn0S08OmDMd
	oHWvD/RoAQIxGqqXWKm34svc7rgwcFBjnnKm06Unf5hvrMWiX/WBBzVUjJ9GVuC8hAcOhamVsox
	x4aAfcEr4pxNetZYvxdpibRHwgaAhedhb9qpGFXIPu+NbpJrap/KRFRkiddMHpVU73Z0cCraXYO
	yVhBVnc+nlSQGF0dGwnIvbE8R7dWHz1NhJVqPTTlt/ovWIZsHazZuCzKiQoEKTCmYMXu5BC8+gb
	8tsTq/H7xLam7YaNOeC5ePZO4Vd5y26jzljF+B+daeOL3iTJAJOu2d3Ap1kMPsKQxK1NwqzZi/B
	L1vIbOtnhioIzhSuynogduN1xNPmxfwNfs+LpQ0xMKJhYkr4Dqzrs2eYh/DOVAxZ7Tp6PwLTcbA
	Zs2mWnnZlzhawx9h7qonrQ+mlV0NRRkUgUk0htD+fZpqzHJGXpXoPL6AkpfEMpUMP4x7RB9d/hL
	g6PZa5Pb45M5Weg7F5u53iT6CDkf2Uoj3NkXWg0nvejDP8znjfk6W1WRWV/gHjBLOHEzE8GZSyZ
	Rar1W/6SeHNiowJWj91O2aJMR9kjz/d/D2pOdKcKBZlh8fkrWi1O9OaKZ693oZ5uOiqCOHBMbtk
	zLPjQ0mCU/cl4jHpw7+RCaLf6x4bXYWpk=
X-Received: by 2002:a17:90b:4d0b:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b8ea01cd0cmr1308580a91.44.1797118714688;
        Sat, 12 Dec 2026 15:38:34 -0800 (PST)
Received: from cs-arch-srv04.cmpt.sfu.ca (cs-arch-srv04.cmpt.sfu.ca. [142.58.10.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff604sm759420b3a.6.2026.12.12.15.38.33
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
Subject: [PATCH v4 1/2] KVM: nVMX: Don't clobber VM-Entry instruction length when saving soft INTn
Date: Sat, 12 Dec 2026 15:38:05 -0800
Message-ID: <20261212233806.1736469-2-ma.mandourr@gmail.com>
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

When a nested VM-Exit occurs while L2 is vectoring a software interrupt,
don't save its length in vmcs12's VM-Entry instruction length.
prepare_vmcs12() already reports the length in the VM-Exit instruction
length, where it also overwrites the length saved for a software
exception, so drop that save too.

Fixes: 5f3d5799974b ("KVM: nVMX: Rework event injection and recovery")
Suggested-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Mahmoud Abumandour <ma.mandourr@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index d0e09d59c41..d4df14236c5 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3943,11 +3943,9 @@ static void vmcs12_save_pending_event(struct kvm_vcpu *vcpu,
 		nr = vcpu->arch.exception.vector;
 		idt_vectoring = nr | VECTORING_INFO_VALID_MASK;
 
-		if (kvm_exception_is_soft(nr)) {
-			vmcs12->vm_exit_instruction_len =
-				vcpu->arch.event_exit_inst_len;
+		if (kvm_exception_is_soft(nr))
 			idt_vectoring |= INTR_TYPE_SOFT_EXCEPTION;
-		} else
+		else
 			idt_vectoring |= INTR_TYPE_HARD_EXCEPTION;
 
 		if (vcpu->arch.exception.has_error_code) {
@@ -3964,11 +3962,9 @@ static void vmcs12_save_pending_event(struct kvm_vcpu *vcpu,
 		nr = vcpu->arch.interrupt.nr;
 		idt_vectoring = nr | VECTORING_INFO_VALID_MASK;
 
-		if (vcpu->arch.interrupt.soft) {
+		if (vcpu->arch.interrupt.soft)
 			idt_vectoring |= INTR_TYPE_SOFT_INTR;
-			vmcs12->vm_entry_instruction_len =
-				vcpu->arch.event_exit_inst_len;
-		} else
+		else
 			idt_vectoring |= INTR_TYPE_EXT_INTR;
 
 		vmcs12->idt_vectoring_info_field = idt_vectoring;
-- 
2.50.1

