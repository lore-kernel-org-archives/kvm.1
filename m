Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742531;
	b=DFdVyo8wN+jMyvufowwM0/Os43zUb+y3JnE8oquYTx10Kgfk8+w3wqsT18/x+MIOlRYQ
	 YnvB6q6vTuWdR1KWStrzMxVQuksZHPcg8aER4VtfZ/NhD+rmqZh0RBsg95DRuVdznFU30
	 boUtFpGuZUicul1riikhQaZfAmO3foQb6UxgZ4MBe/G9wASAX6Q53v/8Mx9YMyjPHFXet
	 Ebw3Hp3x0CiwG+qPQE/NmXBeAf8sSFKg8wN6hQsI5nKDRSOQLFWTp0/L8iktsNiTAwrWW
	 BtPPG9G7Vp4n7O5e4JuCvGVK1qMrtADKoXRjei4C4PvXK8NJt4L1lvpxUgG9BaQmDUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742531;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=Tb6V7BCIeqwMT8YvCuTl3ml6CUQS+EeDUBq7rD1gWh0=;
	b=BHlrtHrXkNEgI5sEx0AhPtEfv0XM8D1ZjdrX6fMtWQeKhdsAPtv0hdbaaWnAkeLZNm3i
	 a5olEL4GxL0hI8TWuJ1Vqhc4/kW6ef+9Qjfy3r22ZR6aSqcOb8gUCkne89b99uqDkdv+O
	 qN1EGk02MK+sTfKUKvuVi63LZeuCehhkeEcBOMiUpcJgqBi03n8vtv38okZb1R1uV7Jhh
	 hq6Es+ineCiSYtCLxfBYZAicXvEthO3ZmC+Tex+LKGIwpGlfnvltPk9i/nrJ8lovHQa/x
	 Fyb6B2pZoe57AZdQy8ctssuE0bn2takJQw3U35W+sIyrui/3tTj2FRd5SPQNMYUJX7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OGNRE1Kv;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1991E606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 15:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1991E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OGNRE1Kv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796742531;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Tb6V7BCIeqwMT8YvCuTl3ml6CUQS+EeDUBq7rD1gWh0=;
	b=OGNRE1KvY1hM+KLmkyUK46I9+WnDeEOFnwF7oRlOpzUtqmfSwU+HNRSMfiGWQZe34P6ibZ
	RGEdBFkpsaGf+aeCJCHioIjeDD3Pm7Oz7q8LXWBt5CUBf0KcOk1mnoayjcBlhQv/kmuCvj
	13fQMZKnYWL/hEHGYYO5r3mndqmZC9E=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-77-pEe33Y8EPfym-3-vY5y6Mw-1; Tue,
 8 Dec 2026 15:08:45 +0000
X-MC-Unique: pEe33Y8EPfym-3-vY5y6Mw-1
X-Mimecast-MFC-AGG-ID: pEe33Y8EPfym-3-vY5y6Mw_1796742524
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8171D1977514;
	Tue,  8 Dec 2026 15:08:43 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 8121E67A;
	Tue,  8 Dec 2026 15:08:41 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: kvm@vger.kernel.org,
	Amit Machhiwal <amachhiw@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org,
	Laurent Vivier <lvivier@redhat.com>,
	Chinmay Rath  <rathc@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>
Subject: [kvm-unit-tests PATCH] powerpc: Avoid dynamic relocations in the read-only text segment
Date: Tue,  8 Dec 2026 16:08:40 +0100
Message-ID: <20261208150840.827278-1-thuth@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

cstart64.S stores the absolute addresses of stackptr, tocptr and
dynamic_start in the .init section, and of tocptr in the .text section.
Since the tests are linked with -pie, each of these words needs an
R_PPC64_RELATIVE dynamic relocation in the read-only text segment.
Newer versions of GNU ld complain about this:

  ld.bfd: powerpc/cstart64.o: warning: relocation against `stackptr'
  in read-only section `.init'

or even fail with "read-only segment has dynamic relocations". So far
this has been hidden by linking with "-z notext" (see commit a2891d95
"powerpc: Link with -z notext").

Most of the code that loads p_stack, p_toc and p_dyn already adds the
runtime address of "start" to the loaded values, so it treats them as
offsets from "start" anyway (since the code runs before the "relocate"
function is called). Store them as offsets from the local "start" label
instead. The linker resolves these PC-relative values statically
(R_PPC64_REL64), so no dynamic relocation is needed now.

The users of p_toc in start_secondary and of p_toc_text in call_handler
used to rely on the values being patched by relocate(), so they now have
to add the runtime base address in r31 explicitly, too.

With this change the powerpc binaries can be linked with -pie without
"-z notext".

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 This patch is required a prerequisite for:
 https://lore.kernel.org/kvm/20261113120101.145183-1-thuth@redhat.com/

 powerpc/cstart64.S | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/powerpc/cstart64.S b/powerpc/cstart64.S
index 86dfc7fc..70f6d623 100644
--- a/powerpc/cstart64.S
+++ b/powerpc/cstart64.S
@@ -142,6 +142,7 @@ start_secondary:
 	subi	r31, r31, 0b - start	/* QEMU's kernel load address */
 
 	ld	r2, (p_toc - start)(r31)
+	add	r2, r2, r31
 
 	LOAD_REG_ADDR(r9, cpus)
 	li	r8,0
@@ -169,14 +170,14 @@ start_secondary:
 	b	halt
 
 .align 3
-p_stack:	.llong  stackptr
-p_toc:		.llong  tocptr
-p_dyn:		.llong  dynamic_start
+p_stack:	.llong  stackptr - start
+p_toc:		.llong  tocptr - start
+p_dyn:		.llong  dynamic_start - start
 
 .text
 start_text:
 .align 3
-p_toc_text:	.llong	tocptr
+p_toc_text:	.llong	tocptr - start_text
 
 .align 3
 .globl hcall
@@ -253,6 +254,7 @@ call_handler:
 0:	mflr	r31
 	subi	r31, r31, 0b - start_text
 	ld	r2, (p_toc_text - start_text)(r31)
+	add	r2, r2, r31
 
 	/* call generic handler */
 
-- 
2.56.1

