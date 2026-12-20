Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786755;
	b=QaQ3FIrKUl4tjbh4GCPj9SdIJq5iDgNnft3MMsEVI+JZZO+wN+Ys7XoK61aV/YQrbSwp
	 /3CGRPT9id/Pdg5KdydfqnJCcjb3YQqZctvfa4heG7ZjBiwP3zQuPgWLeeqO+1z4HPRxn
	 cPkuZFbCoPFAhBFoz3FHYn5mhJht0pihzZ1GTy5Ofsu1ml2ZhJLPUa4GxDWYY1j+2560S
	 9pQff1JFT/2CV4Ry3Rkw+Ks8nGFpEiZ11F0vLTW4hcWAM4beTNCMU9xJYrDZiUSa4Djan
	 dAKA2u5amCqYrmVyxONYk2CMd+4vbFi4PL8N4HYdm8l7Y9xjdClBfTIcB/vYcnJYcXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
	b=37OYaZozkyaIIO5wcLeunmAL3yGzisim/mY1B9V1FYNFYmzfHWrTxzkPlHWMmSZGci1X
	 kOmJHxrYVWfTKusj5Imh+xnyKssvO3LLBjuRbKviIybfLN3zbcEF7Vyjo3Q1zhZMqQHYL
	 mK5vutFaHycXX6Tq+H+R3KVBjPJrKA9VKEWapquLLFBmtkDzEJBrfthBphKM3BL+87dXm
	 ZlVs3FzkiNT0pIAi5Q2MPCBuKMsQuTWqk/M6zHB5bhBcyPXFfyFrL2W1gesnyTPaL/Ld0
	 oeocSyas+QnRBsjbuaMPniVKo9tcGvUkOqJGKMlk99YRV0IfNtmd7WhfkjLJawWGElw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euFpDPUH;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DC9606A68D
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 17:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25DC9606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euFpDPUH
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9528b562a48so104084985a.1
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 09:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786754; x=1798391554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=euFpDPUHVTlOV580M6+nR4GOnqX15qQABV+kU1jorSc+9EYm0R0/z2/aKDt2zC2iEK
         J0BZ3RndnC5l3EAyTJjr8pssfA/Py19nuuZIQGdtp+kay7Zb0FVpH7GnWfNZdfX/3/Om
         C2t3CckGlvuzig+EvTs+q/BIAKDV6Oq0XOpdVL8AvUx19lhmSDq/Rgz5/h5dpsZmovpz
         hksfZCH86zl8bws1WptPbb+czmuGT0WOWD/MgFZEwkvdgwkQSvRtnYP/ahnjjBsLbg3o
         AaFpdvuM5WHL0L9vv8IUeiORalJerXVrcxxeIvuw9RSdfT4er/lCHImwWCl88qZh0dfM
         d55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786754; x=1798391554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=Q3IZP9LokQ/1rAH4nbRJeh6LAZObzOQZQizc+Tmk3XqIqtqgxT7L23ChUybZgga4oa
         gGgLTv8c9tHPDnC9wbDw/WDbpBpc9rspm6sPqNGmTHrpaqbLgt5p8dBJdPpuvfma1kCN
         vvWv9IhW9kPfoTeRTbNaWxWZD075/T/U9Bbl+6RCEqTZI3r0bcOh5LQ3Z0p1bhbEluTp
         n6y1fbVPW6tI3TNWTtIruLfUtD3ozQSKlpIeGnfEcyCNMZhVhf/++pBV92YaDv6Qy42z
         bKOIJ9Cn5R+RfayCuVygLk8ZXyh0gDtn0UDBhRaJqKtcBieOBokfjd0q1NH6sl8xyLwM
         pf2Q==
X-Forwarded-Encrypted: i=1; AL+hErGtAZ1SoEDSckwgfHObFmCgzWUTgbmicywnMbb5s9wgz4MMXuFx6gD51twH1AUD6W/t9Yo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrRcIEyLraBT/Du0Bt0DKRcpZ3KbxySjTpz6vF8+BtdZ9eAf43
	N3b2bM7BwJHa9WyXmhdFWvUKPx3dpLUhFRFY+8MqUKcrS0ciUTgW4eb4
X-Gm-Gg: AZFdTZfohIhSDcDO+MVHergopz2XuHuppCElICJwHdie5waCZVcuUp+aLQGbK1dTJow
	IUBQbauMTZXaCwMebP0kh+9yp7/LF240f8qNjZBQKbHO1ilOuxz6tRgquHqDfh0GhPZlzWoxs19
	jA+bndwo1jBqN81xgBHyf33xuneG3Id/2SjPNPGa/owJE8sQFVAaJFr7X494lH4eGVldYhqCMzw
	sQmW3baG1oPRyAOeRcqn1Fh/2lmqlvAsglq/L7TsIut5SP3aZBCnHBqslS5HmqwWwm8Jr9i9Cg7
	WkrFvY5xh49DaXL4bVetYyG5h6i1wTPUiWMNwADbvjx9nyX6jymMUrSDRwtNeOAF1KJCxOnP15/
	UOFfiDTnnyXJSUl2oRlVr8SePlH7etVB8CB3r1yCtEuoBxyTwVyf8QpjeY7nUSLZpKogn/lAC3c
	/Up0rFJQGLQHl7FhIVHaY3sd886tLBmsAdZi0jsyQAyM1p1QJ6q8zkwphMU9JladhCMoCeaNm48
	GOEXpssc7scXg1jlzg8AfVpkB289gwmUw75KISkrqNIhRbmMdS86Bd1iYXTwGdf56b/M6H1m/jW
	cxjhI12xMA+GW7hOYKJZpkQesLzW7vTN3ZVFqyC50kJHf1L60b3EYVbk3yMfsQ8zBae7TcQwv7v
	rYFG+W/RROKHneb4qrecds8ITFqisXyfv8kwLLy9SY1C7f1TX
X-Received: by 2002:a05:620a:3185:b0:94c:ed16:1000 with SMTP id af79cd13be357-951de08a322mr856746585a.49.1797786754100;
        Sun, 20 Dec 2026 09:12:34 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15fadsm36823576d6.12.2026.12.20.09.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:33 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 20:12:26 +0300
Message-ID: <20261220171229.35156-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220171229.35156-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
 <20261220171229.35156-1-ndokutovich@gmail.com>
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

handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  This regressed in
commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()"),
which made vmx_check_emulate_instruction() return
X86EMUL_UNHANDLEABLE_VECTORING when emulation is requested while the CPU
is delivering an event and the emulation type includes EMULTYPE_PF.  If an
EPT misconfig occurs on an IDT access while vectoring an exception, KVM
re-enters the guest with the event still pending, immediately takes the
same EPT misconfig exit, and loops in KVM_RUN without returning to
userspace.

Do not shortcut through KVM_FAST_MMIO_BUS when
vmx_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
instead fall through to kvm_mmu_page_fault().  This lets
handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..a6724fcbb6ee 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6009,16 +6009,23 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
 	gpa_t gpa;
+	int r;
+
+	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
 		return 1;
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
-	 * nGPA here instead of the required GPA.
+	 * nGPA here instead of the required GPA.  Skip fast MMIO if
+	 * emulation during event vectoring is unsupported and let
+	 * kvm_mmu_page_fault() resolve stale or zapped SPTEs first; active
+	 * MMIO SPTEs reach x86_emulate_instruction() which reports the
+	 * vectoring error.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
-	if (!is_guest_mode(vcpu) &&
+	if (!r && !is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
 		return kvm_skip_emulated_instruction(vcpu);
-- 
2.43.0

