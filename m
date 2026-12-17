Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516756;
	b=XdvNcUXtV4COU5dEKbsg/WYTiyQDTyfr3IrngZ9QTG7qCTv4LxxwB7e9NAuOt7KpoUgH
	 /m10OvXQL2Fo2IcfRJ6ylig0rE2HQ4SF7Qq5qngZjI/eUjqdC+pmfk3FviNVF9HjKC9Rs
	 WVFf1kmU0v5/C/MGQmge6pQymPxZEAFbBYm9JJBSxsPDZ1iqTxUHAEU7EeAQ4viFI8EQA
	 khJQkR7Kklv4SVeG+fF3p6C9vZJGIjwUsS4OXYggb0WKlEJqmRC8/j3S6kp8SYXGG0uDV
	 3xiTZuOQSz3LnEThv9OQPEJXOirjn4iuOpWwlsmtarQcaIRmPXyfpVJsfuaYAJdLKdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516756;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=eHDi2oHBSBbDSIm+g3sa0n5amqVcK+Ev0DUm9ppuGZ0=;
	b=2Jl9PH3fPeAwq40DxqDsarOqXN9B9IQABrP7A5jsVI/w/vQxqwMzToEB9vbmTvu88IP6
	 KE8hLRL8ZaoJrFhuUl4QACHqEtHmmqR7XgdsP6YQuZpWK0PMLNzMcbGpmPV7gxl8zgY38
	 b9zg+4wWiuhwETHXjr1cDfO1eqfKHBW9Sw7ZIOO0TV6kpfofMq5HrZ38QS44ZiXfGmIVo
	 vcXcF3Na+SyVFvwzM/IU54IsfHzNVLxRcfkreDq0M1s9EjmhxuwxZFkU7tbEGRFvz24jk
	 tqkeS2pqUBPcA8lRrZrjl5aqrIx7LXA0oniAD/ZiXEl+2kiKGQkLRaBn4DTOuqMCBwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Sc42bnAE;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4AB606A32D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 14:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A4AB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Sc42bnAE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797516754;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=eHDi2oHBSBbDSIm+g3sa0n5amqVcK+Ev0DUm9ppuGZ0=;
	b=Sc42bnAESl5hKr0hSa8kFRutKIhm4qJ8+FOAw+SX25FUkT3qk70nC4sgZ2ydCE6isUEltE
	9x7K/vfoB0qCh1xNADzNE34AO80Duz472SyPax9Yp0RFxoSoMfGuZeDOD9quN4Zd3k1iAQ
	XUxOiHdl0Cj90SZjXmZjKBL4ALuLoj8=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-322-QvhJwukKMKa7I9DcuQswzA-1; Thu,
 17 Dec 2026 14:12:31 +0000
X-MC-Unique: QvhJwukKMKa7I9DcuQswzA-1
X-Mimecast-MFC-AGG-ID: QvhJwukKMKa7I9DcuQswzA_1797516750
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8FDCB1956094;
	Thu, 17 Dec 2026 14:12:30 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 726C51956095;
	Thu, 17 Dec 2026 14:12:28 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: mlevitsk@redhat.com,
	peterz@infradead.org,
	stable@vger.kernel.org,
	x86@kernel.org
Subject: [PATCH] x86, bitops: add memory clobber to constant {clear,change}_bit
Date: Thu, 17 Dec 2026 15:12:26 +0100
Message-ID: <20261217141226.141768-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Back in the day (at the beginning of the git history) adding a memory
barrier before or after clear_bit() used macros smp_mb__before_clear_bit()
and smp_mb__after_clear_bit().  These were compiler barriers, matching the
lack of a memory clobber in the constant branches of arch_clear_bit().
Commit d00a569284b1 ("arch,x86: Convert smp_mb__*()") then renamed
those two compiler-barrier macros into smp_mb__before_atomic() and
smp_mb__after_atomic().

Later, the memory clobbers were added to the non-constant cases by
commit 5b77e95dd779 ("x86/asm: Use stricter assembly constraints in
bitops"), because the existing memory operand isn't precise enough
for btr/bts/btc instructions.  However, because that reason doesn't
apply to the constant case, it was left unchanged.  At that point
smp_mb__before_atomic() and smp_mb__after_atomic() still had compiler
barriers though, and everything was fine.

In Linux 5.3, however, commit 69d927bba395 ("x86/atomic: Fix
smp_mb__{before,after}_atomic()") did the opposite of what the subject
says: it strengthened most atomic RMW ops to include a compiler barrier,
and made smp_mb__before_atomic() and smp_mb__after_atomic() no-ops.
Unfortunately, clear_bit() and change_bit() at that point still lacked
a consistent memory clobber, which means that this sequence:

    clear_bit(CONSTANT, p);
    smp_mb__after_atomic();
    if (READ_ONCE(q)) ...

could now have its read moved before the clear_bit().

Do it now, for both arch_clear_bit() and arch_change_bit(), to avoid
any reordering in the presence of clear_bit() + smp_mb__after_atomic().

Link: https://lore.kernel.org/kvm/sashiko-outbox-274390@kernel.org/
Fixes: 69d927bba395 ("x86/atomic: Fix smp_mb__{before,after}_atomic()")
Cc: peterz@infradead.org
Cc: stable@vger.kernel.org
Cc: x86@kernel.org
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/include/asm/bitops.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/include/asm/bitops.h b/arch/x86/include/asm/bitops.h
index c2ce213f2b9b..dd57af6ab5af 100644
--- a/arch/x86/include/asm/bitops.h
+++ b/arch/x86/include/asm/bitops.h
@@ -74,7 +74,8 @@ arch_clear_bit(long nr, volatile unsigned long *addr)
 	if (__builtin_constant_p(nr)) {
 		asm_inline volatile(LOCK_PREFIX "andb %b1,%0"
 			: CONST_MASK_ADDR(nr, addr)
-			: "iq" (~CONST_MASK(nr)));
+			: "iq" (~CONST_MASK(nr))
+			: "memory");
 	} else {
 		asm_inline volatile(LOCK_PREFIX __ASM_SIZE(btr) " %1,%0"
 			: : RLONG_ADDR(addr), "Ir" (nr) : "memory");
@@ -123,7 +124,8 @@ arch_change_bit(long nr, volatile unsigned long *addr)
 	if (__builtin_constant_p(nr)) {
 		asm_inline volatile(LOCK_PREFIX "xorb %b1,%0"
 			: CONST_MASK_ADDR(nr, addr)
-			: "iq" (CONST_MASK(nr)));
+			: "iq" (CONST_MASK(nr))
+			: "memory");
 	} else {
 		asm_inline volatile(LOCK_PREFIX __ASM_SIZE(btc) " %1,%0"
 			: : RLONG_ADDR(addr), "Ir" (nr) : "memory");
-- 
2.56.1

