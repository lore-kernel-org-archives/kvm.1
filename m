Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634284;
	b=YTlxgO/q4HDAGH73YGNpHr7kda11WF9bbeG6d7HeNHcgL6q6I/SyhBY3eg+NT3HGRujY
	 eZVpNpQ13X55gDiXwg/GSs2vgN7Abwi3nlse/wJhFVnbkI8z+iPLiwiTDuhl9/kzx9/wx
	 HYG0qQveEWKfXLIx9wRqZv7BRH28Ii8wOC9TTNmZ0vIyomtx26XoXmw4wBGZeeR1aJ+op
	 wYN0CKfDSKIQnf3QREHhUKZWzt2VIup2wKR7ya9I6x0IjWaTOQp6nj1MSN701EubsiUN6
	 U1kmEjNWmYrQt0bcXX+OI35jsAqwjqljH+OlUOPHx/Xurj8q8SxzkSvztw9Cz2Kxksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kJGwZA+JIEYMTNz2gGwVn71tud+wjaIQr7qPoJ39jtE=;
	b=LP9bwj+Aq/RFGezm52J5osGHuwjYBMY8mviFxE5jTZiduxhQUClftmwu4jSPHfIxdNmK
	 Q9tMFVgCKIWZtt5m4sl5DeKY4U7VNFfTssv3UXF9LgqX18FDc2hYHQnbRoMipN805xAW3
	 XFRyT7nxKKcL/oFSBqwVYUNtBfvt6EMyBhj5O8t7GtUrtMiBvAugGgZFlU8F4K29HFYH3
	 XUNfKV9eGqtlj9wNpz10QmGRDUpcD7AWo6ffX/oGXlTljZTYE6XpeaSmTXykEPT+FsB5Y
	 BeFhMEQL26YKWLD5XSqpwgkXbqd0sI34DMvsk+ndDqTNG9oUpOgdIzwk5Td14biIWvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcdUPh5Z;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5762E606A31F
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 12:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5762E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcdUPh5Z
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7607efdb3so63584095ad.3
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 04:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798634284; x=1799239084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kJGwZA+JIEYMTNz2gGwVn71tud+wjaIQr7qPoJ39jtE=;
        b=jcdUPh5Zsv7vTi6wE5ogNVIdVaJObDuHBjEreuqIxHVBvKNB3a6ScT6l33QjtdZXyF
         +LcZHOLPE7aR2xwf0uIGro0DAPatMuJqNFffZVUHWTgRKvixx0JGTuUAcq1aFuWwhDdN
         9mspDi2URkbJqcwM0Xx2L0sVJsNmZyAIRnOAbr1QRJFjIgcnzDeqrOe62IG4nlNptfbn
         yw7uSHTpxFbf9BSJflsa+zAxMUgEKy7nKx+mqDlJdRIhlCgXrKwf/DOTvjbvFFUOHrVP
         uUQ9xcHozHXX0sx0BL6Olub4Bv+vk3uvQqAJ20kU3U68cLm8UgoA6IAlE80tY8oTyiKV
         4E5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634284; x=1799239084;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kJGwZA+JIEYMTNz2gGwVn71tud+wjaIQr7qPoJ39jtE=;
        b=oJPMgEUvi60V9TkIKmK9pplHsGCesPNjgOSbt9rXSaEszuTFszWaqgpPl0BjykXAPM
         dAC/LvV656KbB+isy1LYcHqfw3smqxPna/k0DZwodSAu8XRRQ0ngHdpZQIdrAG0+VtTF
         6iy0svOr6BtJIVjFL0+Km6vKqJg7d+ilRnTaWl7jtU2/LZIXUYrMsczuejJHNWcgi5Qc
         vibGe1xOfynGuw74NEC8V3sXtBT3xYRdrmM4K6cY/kYkdQ3nwwqijrYILEVHQlDxjEUQ
         SlB/7bZpGcPWNYVSO1AI2TQXarpWUomjslk68IwQI2HyCElpW1hwHsJpRfQlS9BuKccR
         SK+A==
X-Gm-Message-State: AB4q+uGjkp107YYQCcHBQQa6BEk1brF43UXPgedXSn7oFL3Gqr98FZMM
	p+ubVANJA4qRDIuSTjRfdpoygtIH4UrvuCfgekBS8jI4R7FTJKyqIzu3
X-Gm-Gg: AZFdTZcBCttA/CqhUDseU54lUdG6wFczACUkSL3wJ9qdc8LVQ+wkBwmtbRMZnBmLOIY
	Cdn7oWQE7FNVQYwwyZxS/EeAkr/PBBbb411PmqN0mvnx1Ca6BMOXlDZNgIhfftkZYxhPxXLBOV4
	Oef1XK2Su2BbvE37Jf4vX2rHuBX18mNIqa3/7CwvRyk8FXWHxAb7xwkNFf8oxlTHjRaUey0wS9I
	O6Fgg/ZM/hyOV+dLFb0ijz/rFBNXhcKwbUBoK+Fh1xUZ5pySvZs5UrROFOh+3hOCGgbQDg7UEdx
	0S2W2ofSwSsiQJgsP+ktaKxB7KxWOLDf0RvCjRWGaJMDQi+qlaxl1/PpajrwkPbBE1pCLoPucOP
	lVnrBdVpDPbvhXQO1UQzCL9cLGMo8pG3RPD/uLLi2Y6nU4eQwNVk17969on0ktMOZMPWnB09vMq
	8Y7D4BdFN5l51tfmi1CzusI3buRDAgQQpTQRQqZW/f/HE62sa/ZFw+YWyrgoWkaAGDbeXkZnPlp
	oO+CeRa5opo1ijwtT07EIw0vzhWUP48h3BDXp8i2apmo+z8YdOkl8rpPI4+V0BRL/KjLJYNaZNj
	wAYD7sYbbFhPPerCPM5kP4p7Afc8LVB486BjTiymYC+9GiSR71TkM9xcgXkeedmJYmVMFUEDgm6
	wHgEVKQwhY7YXkOIj
X-Received: by 2002:a17:902:cf42:b0:2f5:7ba1:2b15 with SMTP id d9443c01a7336-2f772386f2bmr216292795ad.56.1798634283688;
        Wed, 30 Dec 2026 04:38:03 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ced1ae2esm111970425ad.6.2026.12.30.04.38.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 04:38:03 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: pbonzini@redhat.com,
	seanjc@google.com
Cc: kvm@vger.kernel.org
Subject: [PATCH 1/3] KVM: x86/mmu: Don't skip the last rmap when aging an unaligned gfn range
Date: Wed, 30 Dec 2026 20:37:57 +0800
Message-ID: <20261230123759.18158-1-flyingpeng@tencent.com>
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

kvm_rmap_age_gfn_range() steps the gfn by the hugepage size, starting from
range->start.  If range->start isn't aligned to the hugepage size, the last
step can jump past range->end while the final rmap hasn't been visited yet.
E.g. for a 2M walk of [0x1ff, 0x201), only the rmap covering 0x1ff is
checked, and the one covering 0x200 is skipped.

DAMON's vaddr mode can generate such ranges, as it ages a hugepage with
[addr, addr + size), where addr is a random sampling address.  The page
being sampled is always covered, but the Accessed bits of shadow MMU
hugepage SPTEs in the tail of the range are neither tested nor cleared.
This only affects the accuracy of aging.

Walk the rmaps from the first to the last one instead, as the walk did
before it was made lockless, and as for_each_slot_rmap_range() still does.

Fixes: af3b6a9eba48 ("KVM: x86/mmu: Walk rmaps (shadow MMU) without holding mmu_lock when aging gfns")
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 arch/x86/kvm/mmu/mmu.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 9a5c13e67536..2484b0ebafdd 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1787,13 +1787,12 @@ static bool kvm_rmap_age_gfn_range(struct kvm *kvm,
 				   struct kvm_gfn_range *range,
 				   bool test_only)
 {
-	struct kvm_rmap_head *rmap_head;
+	struct kvm_rmap_head *rmap_head, *end_rmap;
 	struct rmap_iterator iter;
 	unsigned long rmap_val;
 	u64 old_spte, new_spte;
 	bool young = false;
 	u64 *sptep;
-	gfn_t gfn;
 	int level;
 
 	BUILD_BUG_ON(!IS_ENABLED(CONFIG_KVM_MMU_LOCKLESS_AGING));
@@ -1810,9 +1809,15 @@ static bool kvm_rmap_age_gfn_range(struct kvm *kvm,
 #endif
 
 	for (level = PG_LEVEL_4K; level <= KVM_MAX_HUGEPAGE_LEVEL; level++) {
-		for (gfn = range->start; gfn < range->end;
-		     gfn += KVM_PAGES_PER_HPAGE(level)) {
-			rmap_head = gfn_to_rmap(gfn, level, range->slot);
+		/*
+		 * Walk the rmaps, not the gfns.  range->start may not be
+		 * hugepage aligned, and stepping an unaligned gfn can jump
+		 * over the last rmap.
+		 */
+		end_rmap = gfn_to_rmap(range->end - 1, level, range->slot);
+
+		for (rmap_head = gfn_to_rmap(range->start, level, range->slot);
+		     rmap_head <= end_rmap; rmap_head++) {
 			rmap_val = kvm_rmap_lock_readonly(kvm, rmap_head);
 
 			for_each_rmap_spte_lockless(rmap_val, &iter, sptep, old_spte) {
-- 
2.43.7

