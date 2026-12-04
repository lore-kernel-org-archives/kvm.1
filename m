Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407379;
	b=WQp3NgzLcnB/J47FwmrESS9ZAeVKUjz1VufUKUs7zCygUUXULZt29ObBF6Qb23kUEMTa
	 KNAVBjB/xit2eZRSjZ+8Dp8CTPhZB5bROuEkECPsESuloglA4flGc9ORlGOlCbJgC6+Pl
	 HWLN2UYUgS3KnIE3fGDObYNMhrD08Oh8Hs2todmQFxP9+5iJfFE61VqrPhb6xRD+nlBWh
	 zHAty1cjh0kLM6MvrJTQrrYsTMCYAKBWVccDl6QfIpI1OWYyPTp+u+ZgmYwszIHg71XVB
	 FtgnahUZROcrOsL+8/aC2KdsP1ZBdMp2tw6QGg91jdIFmhsBjkx6jVb6AfVR5xqBDlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407379;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=R4yaQ37RcV+06T0cvqyQTsy0c75sj8kxLatQWBtCOtU=;
	b=PdUgD6rL27rgTKXU6eNoDKVPUbBq7kMDoNrpI/PaLVCTrhP7LyXBLRMMgavVZkx9d2oq
	 H8DV+U4K3uxADTwgbNqocnegzeffI2U48YASXaTkV4i39mtGvW0zx0Sbv0wppAACQuaTG
	 cApLHoeXS6OqzVMQ8oqzKHkPH+o7+LSNOo8tw2DzdqJKhRPvQZoG5bOzsDUBA9QC6Zrz8
	 zfoQHLz8F48GOtr2bS+dTper8a3pBCfo4Dh0vZo5m3vJ0gsncm/d4rtP7HnFMX8mM467s
	 lpCIQTvro6OQlTC8lY5SB14dbSBjpS3HvQrS40AfsTb5/WOMAvGTe5/Qus6wxKWR11g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VziE0olO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B04E606A6A6
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 18:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B04E606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VziE0olO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407379;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R4yaQ37RcV+06T0cvqyQTsy0c75sj8kxLatQWBtCOtU=;
	b=VziE0olOw6YPV6/DJqMCO8X4jSlO+LiG0zcoD7hOZu0JEtEZ/ynYGSpqaEFTBmp1XCY0jR
	0vAiK8CrI2nkG3O5t+DMWxvLBFoT0gmrFi5L0vEeIoddOrFXwlB/M3JsDHceLM3dpWK7QO
	syC1LC571c8PBMxBnCH7lIHNHy8VkOk=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-146-Kfl61tvLNouslvmYtnlsTA-1; Fri,
 4 Dec 2026 18:02:54 +0000
X-MC-Unique: Kfl61tvLNouslvmYtnlsTA-1
X-Mimecast-MFC-AGG-ID: Kfl61tvLNouslvmYtnlsTA_1796407373
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E58F5193A3E8;
	Fri,  4 Dec 2026 18:02:52 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D5E04BB9;
	Fri,  4 Dec 2026 18:02:51 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>
Subject: [PATCH 6.12.y 03/17] KVM: x86/mmu: Propagate the return from kvm_zap_all_rmap_sptes() out of __rmap_add()
Date: Fri,  4 Dec 2026 19:02:31 +0100
Message-ID: <20261204180245.2166967-4-pbonzini@redhat.com>
In-Reply-To: <20261204180245.2166967-1-pbonzini@redhat.com>
References: <20261204180245.2166967-1-pbonzini@redhat.com>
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

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit 4e29a0c758a9ef3668f7e52305a6727796ff516b ]

When recycling all rmaps, propagate the result of kvm_zap_all_rmap_sptes()
out of __rmap_add() instead of unconditionally returning "true", to make it
more obvious why a TLB flush is required.  Barring a KVM bug elsewhere that
corrupts the rmaps (mmu_lock is held for write), it's impossible for
kvm_zap_all_rmap_sptes() to return "false".  And if rmaps are corrupted,
KVM has far bigger problems then potentially leaving behind stale TLB
entries.

Assuming there are no egregious, fatals bug elsewhere in KVM, no functional
change intended.

Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261113155010.442816-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kvm/mmu/mmu.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 0c2bbb9bd301..bf72fd678175 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1591,10 +1591,9 @@ static bool __rmap_add(struct kvm *kvm,
 
 	if (rmap_count > kvm->stat.max_mmu_rmap_size)
 		kvm->stat.max_mmu_rmap_size = rmap_count;
-	if (rmap_count > RMAP_RECYCLE_THRESHOLD) {
-		kvm_zap_all_rmap_sptes(kvm, rmap_head);
-		return true;
-	}
+	if (rmap_count > RMAP_RECYCLE_THRESHOLD)
+		return kvm_zap_all_rmap_sptes(kvm, rmap_head);
+
 	return false;
 }
 
-- 
2.56.1


