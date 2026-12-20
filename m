Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778104;
	b=4KA0nhhwNFUIw1iWY4mbfkiLOOibKEauBZWiJ22BfNS+U5adOQGguvGm7YQBxGb913b1
	 F+FB0U98/qK9Tg9D7S9jActeP6bhMSXhpXQjJeP+PoMSZOSoijK7uBZ4qyaFt35hAGqCf
	 lCe1Nbyr6duj/d17LyHVUfNIoVgbnPTfEvdpfTGdDBEGlRufiqEVdbBA8HEOre2L/GARh
	 ncAe8N+uk3p+mvWikSclEfhmsUVdBaUe8DXsLPYLWuAr4BVsV1ORX1HzgQbQJPsTndPAi
	 W2E+V4Fcy7JNo2ko7natMmEbCPd0hY772CE+sucB1G2tbkz6kfh2AuF1kz6mOuohHNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
	b=YE4//HHvq28g4qJVlClBVsrKSzIu8xFVI0A3jpsc3B0oJE0oE7vkNVJn4ilw+ALhJe6M
	 7O+c8280jCuIckMgMG+DzHlCHA1HvzrljxjgSOMsUIlgU02fjKsg+T61q/fcEEBCXM8Cz
	 TzcE+MMN/xDtPFMNTG/+ZEEn4161Qv6B+fViNzWApreVXCJEsalp1u1eEyhWOvxcRRRPm
	 GkEbqpcoNiaWY8LU49c7vtxAvq0aLEzrvG03B/uCWTSEEGLJFu41yDXvvdmHhXDt8+Sxv
	 H8VG9iE7OMLTYE1k6wwrRxLAwKpR3tCgOr9FOv15LnY1zoIL+zVXT9U37d1dHVVesbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKBbxaO4;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC31606A33D
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC31606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKBbxaO4
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9243e459b1aso30423126d6.1
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 06:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778103; x=1798382903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
        b=ZKBbxaO4l6Isrv1LYcPro/4ZwhufzHrG06SaaPUQoAgYhoSBL6FzmyziJ6Iy2rkToy
         G1fSPMD7NZG9OGOpY3ekBQBWXixssj0UbOwIJx6RIvC2uq+fdYTRCbHxgw1JBREPwKL4
         cN0zP/AXJtXn5uCQTCpgjuyET/iZ4IOF27oPdR+naYT5Uh9owjMdx6OuueQ0UH2qjvyw
         fAOuvL7GuDkxtTy5qBUPz+Csgkx1CfiMzf+nZvDHLxSVpWP5NX0qXlS3DFWCjPctlIxy
         RhYwczBYTGvBS/7yxuGzbinc5MW3xtUGDlXbJpiCQI6JPAVxu309vhbeXkGYZW6wc5xr
         zrTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778103; x=1798382903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6c/4sxCdgRY8PFGNqrAemK0SYl1888NeKLPkWVlDYbQ=;
        b=zqjmSt50boY6p7ID0izXjGPYoUU5e1mtHrs1+SOyf3sf69VPvz/mT/vcilojzS7c4L
         9yJr2Rpos4TCBh7xapgEbn0bO3VrVAhVOeE/JhYAP1N5hObrO1Ugv8gNISCSC9e7Peft
         57lsspre2d4w4kUtBGganitLtp3tjVPL9r4fQcCCxlMs/TVrwdGckDAN7CXQ63Obgcn7
         TC/dwJneVwozwOMs9sX7/auAMF8dZ7gD56W7kri+rRXLj0dKAvlRktFBC/e2hmXQxtaO
         ijfy/z+e7EzNpuvgclHV+r2TJduM07ZasSaHYXx7L6y21UXWZHJKnv74Ec3eLeYpJkD1
         3xGQ==
X-Forwarded-Encrypted: i=1; AL+hErFB75lyEPv1mDRG7vmlv66bMXbcxNLBRfHesy76WqfPM4lDBwbstSUF88UeoeRiUmGSGRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2anRQBLE9GqavKVgQwlG/7IVYfDMhj++Fh0kbLDb0KAc5icAu
	eIS+76PdzhClgN+MmPiIQAeBYVuFp1qThWbO0DxltW8tAoj7c1hSBkjhAtE2dMvyoYk=
X-Gm-Gg: AZFdTZeH0GZ+mtjT1Xx7ZZnddmjhbEZbPhhF9OQ4x6bjm6ZLN5mqL5cpedlFgOM6iye
	cv+Hxbg/Uh7YW8PzIOCdlTtdKPzXWPwvoR1yOzUu4AL1tfEHAkCjjT4dWUKzQsJST+mlSSmbvl9
	b/v/7ESl7q/DJ9KTR8REMnV7QCx76A1Ld24WXR3H8m19iYW1wMqC7zo5D7vaGUzHYoY1Z2XPfBD
	hjlS27rctTvJw+w/tCqpRNJfhueEIK2GzzVo7p80Ik1GU4DqL9q0nC8U5EIeO8of4+xMBmEsigB
	td1Q1UbPDm9qk+HAUxvb3O7XZEdlZeXU9WPFbH211R/4cdSWEk74HKl41lw+i917GYWdNushqts
	gMih4OPa+TACjI4z62Tac1NupPjyjNRS+w0WMMItiUAki1Lk5qbywdKwsqTHrqjP+ZI3aUb2EL+
	AXwug8Rb17SW/R6GETWYgF32hRJBn2K8VXmUBVBmh2hpClp7SB1p/R7DNlYHrvBUiv3zNLCVgcU
	aiMzHVx7aGJ587FOK6ZOegmBJ0Lq99olvF1H/CtGm/IIHM5EW2DrR3h1g3BHYy/yF1XL84EUGmu
	pXRZWeEvlyfZbxsAxtzm4WZmnIb4W2ZN4W1OBO1d6locsB3sjp3lt0GrZDVd2yOOR+pyOe7hVaT
	TojfZ1YqP2Cd+LDJhqHTYN908UQ==
X-Received: by 2002:a05:6214:c6d:b0:924:859a:3b59 with SMTP id 6a1803df08f44-924859a3b9emr27641976d6.20.1797778102857;
        Sun, 20 Dec 2026 06:48:22 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4706csm33855206d6.42.2026.12.20.06.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:22 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 17:48:14 +0300
Message-ID: <20261220144818.1169-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220144818.1169-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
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

Handle X86EMUL_UNHANDLEABLE_VECTORING in handle_ept_misconfig() by
preparing the same KVM_INTERNAL_ERROR_DELIVERY_EV exit that the EPT
violation path reaches through x86_emulate_instruction(), and return 0 to
exit to userspace.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..c28892bf10aa 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6009,15 +6009,22 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
 	gpa_t gpa;
+	int r;
+
+	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+		kvm_prepare_event_vectoring_exit(vcpu, gpa);
+		return 0;
+	}
+	if (r)
 		return 1;
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
 	 * nGPA here instead of the required GPA.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 	if (!is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
-- 
2.43.0

