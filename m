Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634287;
	b=BCQd+XK5QQF77D9ndUpl53n4MLEZlzABaVMpffnJ+5JIzkApFRp62SbOnGTCWUq8n+1x
	 PCNNtQMlJp1SBVY4H7zlsD2JTY2mbA+NlO9npJYjKuhinDV2fYgTPOQDZFeqcmOEGudut
	 x3fSaQmWdM9pkko78YQx/Vj6bvX0ciwql9bVvalZ3baxyUY1Yhd6UhdeBYXZIANJMBWYX
	 QMYhZAKdq7TgGdLl27LP9xZJLYjxyiTM3Fe6odzT8ELERNmlQy7CMbe3TrMOO+O0gn3y/
	 lRAf39ZwxotOuX2CTCPjYB0RiYqKvbCE13Ey5urIgjTN0YQgqnpAHJCO1ULRJa79GCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nTw7uh/ysu8D4/oLcp0wrBaZZhdeXNKkFO8jXnmtsQ8=;
	b=4iTiEqpvSlhF+5kgIekJo3zE+OhBXm3oiPWGYu1UcIw6esPC16bsomC5TEST0C8mw8si
	 R+YqJzBFW2tqZwoefjeKjwBW30p64/awlLhUd6OIEhq1jISwNwBWPbjnRBeC6TMx9fyqc
	 c52IULOHQme7jPrN8su6z5jKKceMUZ2W58AmtefnTDRxLLRuANuqOEdRSHLE2STC7MUhd
	 nMKuEl2Jr8glJY2oLMtlUFC/IwcDWDd3+dYqxdnjNtzzYxi52765uSPhzmUEedEtlBSGH
	 AxJsTaaA2frCzsiFsV0R/CIG2g1UlbQEo9SVqeSSEX69nXqqsuIdX1y+DqsVZmzAaJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7W+N9Sk;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DBB606A691
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 12:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DBB606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7W+N9Sk
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cc758830601so5136554a12.2
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 04:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798634286; x=1799239086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTw7uh/ysu8D4/oLcp0wrBaZZhdeXNKkFO8jXnmtsQ8=;
        b=D7W+N9Sk3eSZND+weygRXjQf2DMNNeOZmpofdYw5A4ZGbqfruvK1SYHwhBlKD4aVN6
         ma0P5X+Az+YJzcjb4UNISAZfLic7ys/1qNe8jCMDCyIIiOo1Jrj0GM0EdMr8wxQG1Cfj
         panGy9+12mnlD1nmJs41LtBu3kw3a2fGim+hXciwf6vFVcAqW82mlnxkcIRuUQ+JQlh2
         JX/PQ7/cZFAM6qlGtdAptHmutcpEp+Cafe1NMUfDHvnUKge44INfZYB0cBMA9RXD5MEY
         5tOy47kM2yQzKfAalWaZjALvEdK5hM3eVBO1+8cFBNB9ZgwgEKGuTfXpdRLR0U2Q3oYj
         h7Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634286; x=1799239086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTw7uh/ysu8D4/oLcp0wrBaZZhdeXNKkFO8jXnmtsQ8=;
        b=RRhi3lzdCAXL/PHUVkg5nLPeDbWx1v2lAOqPqK0ajHT07EADXktJ9S7TIhPET0Zzi3
         i4E/w9PodFgI//v6dGe+7y5g21Y71mqOsTg++IYT3TEvyubKZw78fdXAepq8HW34dFwd
         SSt/CopxvgtY8sQKjHArpuvPoOh1OyehLNygmzLUsxQ3TiQy/55kqW1EwPEwQsYqR7N3
         e5KctnF0hbrD3g98VwV/g5BYnXOsUcW8veXDkJ+kcntUEQ3et8hEBNAe6f8zDQ4qiTP7
         zORUw9SOAB8LWp+9N7p8tPbo1Frr/GWnVqE+QlsLFanBLzZye/mTkkIoUANDplIUA8S2
         c/sw==
X-Gm-Message-State: AB4q+uE/CeZJ5Gf2x4MC6tpM1FFvplxdt+ay6tpXGtAbtDXqK0Y7y4FW
	rNa99m1/zzBFSz6PzpFT/LdedYmimANNd9zDKlmNc4DSh52daxb+fDGP
X-Gm-Gg: AZFdTZedokNfeeO/GYcfgnVUXmnRzkOyLul5C43aWabMs100hoqOI1Zsl7XfllzHcaf
	PrLXO+tvrUp0c+dG3l6HzjSvC/w/pa4EmIDn0lPLINIarK0O7SEUl0xshQOzBAQZxFaLpa2rISm
	pdGcer7CbP68KtK1VxHAwrMx0YCWp+leyO08OVSQQ7jtyTuGZzP2k1Dq5+OwuEV8BI0VXLF/AYm
	+ElWt5xU45ZmOC60XEM1LCGj1NdRS4qt1drtRCLHnNhJF1Y0U10oWvHJSB7a2fPj1nyTJtLIUT1
	y6U1GBbq+U7lSy1eeHHkYza/rpu+6xnmbfGFw1rAG5f2930N7+ymI4alDsY8Zva8XT3Eru09gVI
	/4Z0mQLbyXR/YlGpOB0loZhLCZmi+nX6adWdiFJ+7frctu8DeAUmZVVr/0+F/zRxkhPlSzv971Z
	Osckl795hys/sBS6cSZdYo9NueEMKIqLRkrJJnj1ELTVrAYO8FU7QeQyBBe3bkcnH7tu3zwZ7pt
	L1hsfsdgsYb80dYdG/cD7EdtvC+31UsTzz9EcjzfpEWa+NjcotHiOjBOZq59cTMeTGG4kOZsrCc
	+2Rr06266esc5KNrwmQ2P0OTEQpkFE3TXxr4zdlFHFd+NBCv144LteDQcmqGM7zpMptCrXyocTA
	HZ0V9DM+k/WBitoTi903hAHbomqX0gP6oTERb8g==
X-Received: by 2002:a17:903:384f:b0:2f5:9f13:3da5 with SMTP id d9443c01a7336-2f77237b26emr210172115ad.43.1798634286529;
        Wed, 30 Dec 2026 04:38:06 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ced1ae2esm111970425ad.6.2026.12.30.04.38.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 04:38:06 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: pbonzini@redhat.com,
	seanjc@google.com
Cc: kvm@vger.kernel.org
Subject: [PATCH 3/3] KVM: x86/mmu: Drop the unused head field from struct rmap_iterator
Date: Wed, 30 Dec 2026 20:37:59 +0800
Message-ID: <20261230123759.18158-3-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20261230123759.18158-1-flyingpeng@tencent.com>
References: <20261230123759.18158-1-flyingpeng@tencent.com>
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

rmap_iterator.head is never set or read.  Its type, struct rmap_head,
doesn't exist either (the real one is struct kvm_rmap_head), and it only
compiles because it's a pointer to an incomplete type.

No functional change intended.

Fixes: 9fb13ba6b5ff ("KVM: x86/mmu: Refactor low level rmap helpers to prep for walking w/o mmu_lock")
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 arch/x86/kvm/mmu/mmu.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 51573219cba2..c3dd844a5e25 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1273,7 +1273,6 @@ static void rmap_remove(struct kvm *kvm, u64 *spte)
  */
 struct rmap_iterator {
 	/* private fields */
-	struct rmap_head *head;
 	struct pte_list_desc *desc;	/* holds the sptep if not NULL */
 	int pos;			/* index of the sptep */
 };
-- 
2.43.7

