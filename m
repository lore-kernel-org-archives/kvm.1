Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407215;
	b=SBkfWt8CcAYpgW/kOuEd38kEDRaYWDi5TncG3MKTUgaP62k8HJIN68RZcT8+JmB0ISup
	 1IUY2iagJ1kdvRXmN8KFI4acnUQ6EuVW/LfFzHIEE/dLcsqS4gehoT4sdGTo5WWBvrpr/
	 dR1I44g7+JO6Vf9XM4j8wKqiX8fz/LnLVDuAvvrNTois8spPJZg+SUjQPb87l7gmrlP/6
	 c6Sd7FoSzJ99iDYlhbFTwS3I6Ucl506w7LvV5m21JR1aiDO6l48zUAXhU9MUKhdZBs0gx
	 bqMa02kkXyihzXzf5v9zTLy40P7qUZrlO/hvcne9g9H+iPFQGfYxU3ERNXOmF3rN8wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407215;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=RskMy8XJa18xMaK5Z3ncEjS3VsfT+mU/I/VYVaFCggM=;
	b=A6adDtqsKsrM43FvvTXHTmuyN8p9k/vsiuqW+LJgOkRcYjfo52vVCiXXoRU7+Ytq1iI8
	 UzTDEmnLEC+hnXQqZMsXhL47hZAYTk7nTr3rhzx07mqlE61eoaVwrpEmRzraH6Pii9vht
	 eeaJBfRmUa+2l4mV+9NP2Gvlko4Nq70GS/nAQ93FmxlU3Ge4hwD9In1ce/y9YxAvheuq4
	 t6nqWvqr0/sjq+43+gwZewbq5vbwA3ANzNUrb7sDXHY9B7QXmCnQzjDEqz+uzKe2sYh4H
	 /511keB5WGuc7s93c4uEOh7Q9u1X85mE2feNsfZj8jqG+4xkLrPAUDqoh7dr7UdyBCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aUdgzyEV;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEB6606A6BA
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DEB6606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aUdgzyEV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407215;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RskMy8XJa18xMaK5Z3ncEjS3VsfT+mU/I/VYVaFCggM=;
	b=aUdgzyEVQ0V6hLsikMZ5VpajXY02LrHq25jKyPLc8WLDyxos97gMD5WS3vxwZGjN4LwLMS
	/9A2BY43It++BqdlFJVO5P05zqWhgNKTkpgrYJAJl2HTHVrK7RnA3UmwHwK1/Y+HVFhxDo
	Uq5Iab5n52rDRkOwBRvCVjVhXXHOlss=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-534-2y6VJzTtOFi4XBLL1Z7zYw-1; Fri,
 4 Dec 2026 17:59:59 +0000
X-MC-Unique: 2y6VJzTtOFi4XBLL1Z7zYw-1
X-Mimecast-MFC-AGG-ID: 2y6VJzTtOFi4XBLL1Z7zYw_1796407187
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9BBE41909054;
	Fri,  4 Dec 2026 17:59:47 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 85E03BBE;
	Fri,  4 Dec 2026 17:59:45 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Kyle Zeng <kylebot@openai.com>,
	stable@vger.kernel.org,
	Kevin Liu <kevin.liu@openai.com>,
	Stefan Teodorescu <fane@google.com>,
	Ulfar Erlingsson <ulfar@google.com>,
	Sean Christopherson <seanjc@google.com>
Subject: [PATCH 07/17] KVM: x86/mmu: Flush all TLB entries, not a precise range, when yielding
Date: Fri,  4 Dec 2026 18:59:20 +0100
Message-ID: <20261204175930.2154542-8-pbonzini@redhat.com>
In-Reply-To: <20261204175930.2154542-1-pbonzini@redhat.com>
References: <20261204175930.2154542-1-pbonzini@redhat.com>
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

From: Kyle Zeng <kylebot@openai.com>

Flush *all* TLB entries, not just the currently visible range of GFNs, when
yielding and dropping mmu_lock the shadow MMU, as a pending flush may cover
a bigger range than what is currently in scope, e.g. from a different
memslot or from a different page-table level.  Flushing only the range of
GFNs that are directly relevant to the current slot+level result in KVM
failing to TLB flush entries for previously-zapped SPTEs when running on
Hyper-V (the only time the range-based flushing is used).

Fixes: f285c633cb6d ("kvm: mmu: Used range based flushing in slot_handle_level_range")
Cc: stable@vger.kernel.org
Reported-by: Kevin Liu <kevin.liu@openai.com>
Reported-by: Stefan Teodorescu <fane@google.com>
Reported-by: Ulfar Erlingsson <ulfar@google.com>
Signed-off-by: Kyle Zeng <kylebot@openai.com>
[sean: split to separate patch, write changelog, rewrite comment, add more reporters]
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261119172647.64295-4-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kvm/mmu/mmu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index d21bf4208714..a891b45c6a56 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1664,8 +1664,12 @@ static __always_inline bool __walk_slot_rmaps(struct kvm *kvm,
 
 		if (need_resched() || rwlock_needbreak(&kvm->mmu_lock)) {
 			if (flush && flush_on_yield) {
-				kvm_flush_remote_tlbs_range(kvm, start_gfn,
-							    iterator.gfn - start_gfn + 1);
+				/*
+				 * DO NOT do a range-based flush, as the caller
+				 * may be zapping a range greater than what is
+				 * visible here!
+				 */
+				kvm_flush_remote_tlbs(kvm);
 				flush = false;
 			}
 			cond_resched_rwlock_write(&kvm->mmu_lock);
-- 
2.56.1


