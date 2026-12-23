Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063266;
	b=FzmnQ7TDi0V/ylrtKZanU4/37sk4IGVxksv2Mb/Doie3YB95mgMHGI+pnsw4k0gIbGG4
	 shvhXsspJWnyR9SM/Jn7uX08xh80GGuW0gCvCcGpaLXHLj+8ZTeWFd4vwlZm1jANzaPXF
	 6zjt1tc7rrfQfYzny0JJ/IIo80rIIRo/IVn2RYSx2LUTEaF8T2yS7vIICc89NjzoiynKk
	 uwAfcJJ6oIj19gn2DRlfzqjdxD4qlFQmD+vOxvMk75CLOn5+EUJf1teK69wq1VqqKmGK4
	 TkdTQZ24G/D6ynPDeUFaHkfshzXXBI94bj9zeSOBE37i3YP6XFsiANitLxglI3MaThQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iVcdplJap8LcoXsYQ8rRvliFspKSSdbMmBA18u7kL7M=;
	b=n+dajOTXWLr/E6NO+Xcqu8iHLrYvPIv7wvSqUfKDneogXG3lVNr/sH7lAkGiayDC9zHv
	 MaJqhayervtrNESeVnlBmEtHmzNacCrsjTHXCj3nhF+NDhaU9OI7Gli9yXZiJvN/xEV7O
	 XycqQa/IGsYV1kwjmkU+Ykfv+tK5OU3DfVqHrPDH0QiyfM3zttlJj3MZVn8ZaSc9XbxW4
	 G66PYEatIuAlgFgKzQviRoo4uhMaaKZ7uTs020InqiGNCXLi1+/+G62dbztYIqMcHQ9rL
	 JO7D4Hf9JTFTFLyECi/rBAg0Ew7gi2Uw2sdNW4DY5rHbwJ9tqGtOjbdogsOO5NUb19A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8RmUY7I;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF3F606A6A1
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 22:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF3F606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8RmUY7I
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-952968a0784so227466185a.1
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 14:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063265; x=1798668065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVcdplJap8LcoXsYQ8rRvliFspKSSdbMmBA18u7kL7M=;
        b=V8RmUY7IQrEsH2QmYjtyfWJHIWI3eqKkc47Qx5wKwzMuL2qlp4AJsvD3N/4jrET0d5
         CK1YIn/d/ZDjcSfQP9Kkj+0aXK19iwpvjb759piuXzv129Tr38oaFQWSHPPaxDM/Cvlm
         8rgRniCbo+1wTqpP9LQlUgmG7xKp79ZMtdo9uQ3CjNQ2RC4eWCTlHTHt5RyzoKbPTpV4
         DRB1y8lRyy3zs9+exut4TGelisAjjQ/iAMVrcb3jMrIX+ZC/7Aied1F9oewmIygFFW8r
         ypKvmZD6+Xt6GEgOe3H5f5G7SVQTOpX4sDpNtwR6T0lH2ZQoIxZBJ5qNS09m5CvJyKNz
         ewog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063265; x=1798668065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iVcdplJap8LcoXsYQ8rRvliFspKSSdbMmBA18u7kL7M=;
        b=Daf4YkovV5F8GeLlHKasS+SP7n8caj4eHStmVlJbe/xb7PzNbzqbS3+RhEQHKSM0Ld
         pWeV7JQtGFYU5njsXO3KkMrCbRJrAjkxJnFf/FdUTFv1RdkU65/NQH6p0rbjPD3Up7jf
         Qz9HSuJmAXGdH7Uako/Y6EtwjzfZz3MU8DjaEkJf8MdzSHrepM73fbsdpA5hCrW8IYtf
         wHcHe/DAp2fC9ZRowWe2aFQw2DgaSOE6CbO+DubP1TNiADJo3OrBcdymd7Rbt1vvT78x
         I0v6IehAiNUHk3ChfNrEKkCFtizx5FtyG/KWWri1nEX+DdIuBYTw3SoUy3Xq2/uyt6tU
         YWIQ==
X-Forwarded-Encrypted: i=1; AL+hErG7H44JbD2kjbxBGqINGuuFN37Bb/7vNfnbE3+2RoDBj4jD/VmMahOdcnQL2iCXJJ+RKB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZV5fYPMpGkneEo0IrdTKI9KHbeAVqCIVugWkYAKGnWGJdMcEo
	8h+SnsWUw39/kuL1CbsIAr397X4zZx84zJrsHz5XcpUd/q75sI/wLFej
X-Gm-Gg: AZFdTZeyda7VV8ThP4kLHoPCFU1L7nQtvxlBCHuCPizivrzq1haqfMsKZ1V60EpDGMY
	ByxbLyJA7TSiuGtbn54pqna/m9EXHHNVZ6ta5XmTuzyUYl2OyIAcOpSZz2E8e12Y9PqDILNfN6z
	jlPGbPUUzZjMHgHVGrn+TBSiI8l5mJlf7Z8f6ugXX6vw9rPLpiM6xJi/UPcdO5CP1jsvEc8oo87
	OKSoCUSJnrddniRzrYnkPdrtp2SXwGdBvIqf6GoTbu5AofhO/z89xRazuYiVkFpyMbN5UwXUGKN
	Y9OmRDVMxzTMwDPk3zpLn8ycqt2WRPsqTceSU+w0UKbRGo9ItZdVRc/GByGYydaqrl2V5ElLdwn
	qc7fP0I2FpjW+hArn3kUIqVT7/TV9RIWZQr2alQZVmkTdg9p9P9l3BHeXzWOKObPKbi4fV/3A+p
	CV6FFa9cs95NsAn3H0IZlvYgZxkdRjbe1eHW1um4+ndjhBwi42KDVxDxN7jCN6UABs/PDwmHPkz
	L0ltL3ZNrcfRm/PqlLk6TZtWgbkb9AsSrVDtSm8VY8LF9efPFJ7YPaXy4FFERDP0KQBV7hTHy9x
	MHD1s0EmY88eno8Yn5P1L/12od6uBBqcXNgMSjqNH6E7/OU+bwntlH2yL/w7ZUz7mWDj4QFQjI1
	z5kHJGtfl8QMxruT2d6JBx6Kkcw==
X-Received: by 2002:a05:620a:448f:b0:955:58a1:57f5 with SMTP id af79cd13be357-9562c2eca55mr1315704085a.22.1798063264995;
        Wed, 23 Dec 2026 14:01:04 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm1149620485a.24.2026.12.23.14.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:04 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Thu, 24 Dec 2026 01:00:54 +0300
Message-ID: <20261223220056.58-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223220056.58-1-ndokutovich@gmail.com>
References: <20261223220056.58-1-ndokutovich@gmail.com>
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

npf_interception() treats any non-zero return from
svm_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Handle X86EMUL_UNHANDLEABLE_VECTORING in the reserved-bit fault path the
same way x86_emulate_instruction() does: report the event vectoring error
with kvm_prepare_event_vectoring_exit() using the fault GPA and return 0.
Keep returning 1 for other non-zero results, including
X86EMUL_RETRY_INSTR for SEV-ES.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..4155930ed8ff 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,9 +2039,15 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+			kvm_prepare_event_vectoring_exit(vcpu, gpa);
+			return 0;
+		} else if (r) {
 			return 1;
+		}
 
 		if (nrips && svm->vmcb->control.next_rip &&
 		    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
-- 
2.43.0

