Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319978;
	b=PCEoKWtlLO6qCKjA01n3rj/1ROPQKmEY6E3qTun8sRGysmPWnsJyDih37YG9/bul61ui
	 AQiDrMPHVDSwjc7vgDJCiK6KHtnvcT/TFnmyqL7IsKV9e0RsFfeXGP9JpfroEIK5nIstr
	 jn3yxbGgomG25AkOZhStT57u2bMtJsiojo5jza6Mvs1fQ/zUbhRVmrNygqv38Ztk5yKsK
	 gZ6dZ84rZt2WLu3lNVWiaKxGf4OwtEj3+DVIFjKj7Ybq+sTmlnfKeaszUrv+lRVFLOHyZ
	 A+vqc8li6MToXnldrWPFC4bgFMBoDhb8kKb+sIKMKXZVbvy41u3MNyBCkJyjb5U0umw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ib1TJUzIYXzjhIQDm64K42M5bSrtR60728ojfLOdI3o=;
	b=Zr3eJI8nX5qPVsSn6/KPWsGccucqUwSOJLZcnd08s1jXImSDgLxo9Q4Ec1px9Jcwlnsz
	 eWK6YV2VHJqtLZFc7QnvOP5Z9EubIwzn/YnH3sWc8mdEkQMoyRnDwMy1f0WvCnC3be/FA
	 uUNwob6QrxZ1ZgpbzKRLdicbPFzRypGN5Iv0cpWEk2iCoEFWdMzs1eE8ZV44OAQbXR89/
	 IBFdha+mTwSG+5Kz8VgXFJmU9hXKlxRvLgh0XTtIZ8HsszNLj2WZJGqiaNOLlkp9AXqCP
	 YvuplBROPobhpdKpj5SwNaGuSse5MOhttfnEJIZrkuvhgAEm/jq0zX0ipznVfaxi7NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppzH7TXF;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6862F606A329
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 21:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6862F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppzH7TXF
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2681911f8f.1
        for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 13:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319977; x=1798924777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ib1TJUzIYXzjhIQDm64K42M5bSrtR60728ojfLOdI3o=;
        b=ppzH7TXFDkpIcnF3PUIh/Pd9JNg3gFe8i+oeJG+LbmzHweatKuVlGNVoy2psOwNIQr
         DYlMz1IBgJ8DPN38RiAI0vrW7BUFKoBJWwuPFlniJBsYh5kcXwC1Ias3tq9+vImRmArx
         EHRe7zRJCsPPF3ijhMHLWoOwlPZ+AZIhcDpctNrBQZ1zmuuzdJ2eLQYGCin6GKM6F7cR
         86Ao6RDKjJiddGGYt9ZuNw9rZutewwziiD1Hs6OzgMRDxy6ahasPasc9dLeBsBGn6dcq
         9zbDj3ZLlH1f8hjfIJvxp23Sg4GihZRiGQUEeJzPNqPf1EwvR06pDH2+kToIY0l22JmL
         h+/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319977; x=1798924777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ib1TJUzIYXzjhIQDm64K42M5bSrtR60728ojfLOdI3o=;
        b=1PT9CVFkrM2cdIBU238RDj5QFMhN1ja7d/W/EBAFX9A6AAZOTkeDZrMn2GcwHqKUhx
         gOtdkiGSFUS89ross+iAuKce3huw37v1RGKlj9PQ1VfxDDrfAkXE8TpbJbgjUEhoCA2m
         Pei0SjuGzZryMB/Hv2s2ocTVxTaslY2CUi2+4usuxKeKDF6N/5NFrNziXzN2Cp3W9Oeg
         CTv7FULgxCVhtuxMMqWC0rdkFT/7bcs9C5GHih53g3vDf/VRpZnt9XSNuxgClsaix8A+
         xdconvuu4GOE//edEu5nnvifY379qZEuoGFFhA7VZo2GTQipbJezEumonO8wb5cl5H6+
         6kVQ==
X-Gm-Message-State: AB4q+uEbJEnNxY5egqN/UtwCFRYGzPtgVZIuFemAKJXO4yPg6Hi8gAEa
	kP/VufRbi9i2zj5Edh47hCMfK34aDUj7JnrVoSn/L2FnG3KF9tnAG/t/
X-Gm-Gg: AZFdTZdkaj8+hSfNQHzspnTGIkxm+3hJL7GI4qisSfA0O3TcJyxfJ8tVtnFhIgV4Rj6
	QMhuP4ZCJSi8NloyWyy4BK5ZkagLZ7XOOl2kRl9/HMAASb3alhd7T1vfa9MLRA5qhPVuEWrTuhr
	2xuMuK81sB0VKPZ3v3sqM5PS1db+Bt5NyxoVbhtaCEQAt5LcF0/u5tUzsjLup68IVuspJOMDnsE
	22XaSBhxeYyiT4XDb615+e3hIjCg/iqgzHmaRVyxkfSo8YyWz0xHcVMt+a2Pkv16UqITfPYEeCS
	Zm2dwTH8ToQFwIzdB+uadkCov41daM8HihPuR8ggURTxVcx07GbnsLYYdnnPbY0v7S1gMBnXER6
	3sa6yJklJZ24HVKLfX/hcYqDbke1bz0OBAywXSBtWG31CuAmny795ElPPM0m4wfyvf82jsfp+Gs
	JQAnf/nx1ax+9PrdzQjLoeRD0Z6AlGbc/ymlNqqBJR/9r4Y0BbUblNXZcgV3uKPgQprpk6OLvLL
	l4mPYNhadXjilKAz+LasDlyJFJKNGiuhCghEefJUVmoNjIoamt/XN69qRtzANkYkhycdvnqwjgW
	LCzCVc/4nGOtM2DQaRdzuV8S1276HuxdOgSyuKOcrVYyGcq0E55+S4gtJN3+8vEmT6ZwTHIG5AM
	Jmq+FmbH7O0BSWoiixZ3KfcUBT/NA3Zw=
X-Received: by 2002:a05:6000:2511:b0:4f1:4fa6:62a1 with SMTP id ffacd0b85a97d-4f14fa66314mr12676135f8f.29.1798319976698;
        Sat, 26 Dec 2026 13:19:36 -0800 (PST)
Received: from localhost.localdomain (93-38-67-64.ip69.fastwebnet.it. [93.38.67.64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm50850549f8f.17.2026.12.26.13.19.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 13:19:36 -0800 (PST)
From: Guido Iaquinti <guido.iaquinti@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guido Iaquinti <guido.iaquinti@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] KVM: x86/mmu: Fault on reserved bits in nested NPT PAE PDPTEs
Date: Sat, 26 Dec 2026 22:19:23 +0100
Message-ID: <20261226211924.49393-2-guido.iaquinti@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226211924.49393-1-guido.iaquinti@gmail.com>
References: <20261226211924.49393-1-guido.iaquinti@gmail.com>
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

If L1's nested page tables use PAE paging, KVM reads the nested PDPTEs
from guest memory, via nested_svm_get_tdp_pdptr(), both when it allocates
the PAE roots and when it walks L1's NPT.  Unlike a PAE guest's PDPTEs,
which load_pdptrs() checks, nothing checks the nested PDPTEs for reserved
bits: FNAME(walk_addr_generic) only checks the present bit, and
mmu_alloc_shadow_roots() shadows any present PDPTE with a visible gfn.

KVM thus translates L2 GPAs through a nested PDPTE with reserved bits set
instead of synthesizing a #NPF with PFERR_RSVD_MASK.  If one of bits 63:52
is set, the root and the walk also disagree: mmu_alloc_shadow_roots() sees
a !visible gfn and leaves the PAE root invalid, whereas the walker drops
those bits from the gfn and completes the walk.  FNAME(fetch) then can't
reach the target level and hits KVM_BUG_ON(it.level != fault->goal_level),
killing the VM (older kernels WARN).

Check nested PDPTEs for reserved bits in the walker, and don't shadow
PDPTEs with reserved bits, so that L1 consistently gets a #NPF with
PFERR_RSVD_MASK.  Fill in the reserved bits mask for PAE PDPTEs with bit 7
set, rsvd_bits_mask[1][2], which was zero, i.e. setting bit 7 hid all
other reserved bits.

Found with property-based testing; fix written with an AI coding assistant.

Fixes: 0e3223d8d00a ("KVM: x86/mmu: Use dummy root, backed by zero page, for !visible guest roots")
Cc: stable@vger.kernel.org
Signed-off-by: Guido Iaquinti <guido.iaquinti@gmail.com>
---
 arch/x86/kvm/mmu/mmu.c         | 11 ++++++++++-
 arch/x86/kvm/mmu/paging_tmpl.h |  5 +++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index d2939eb4f50d..14fc9a55d27c 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -4231,7 +4231,14 @@ static int mmu_alloc_shadow_roots(struct kvm_vcpu *vcpu)
 			if (!(pdptrs[i] & PT_PRESENT_MASK))
 				continue;
 
-			if (!kvm_vcpu_is_visible_gfn(vcpu, pdptrs[i] >> PAGE_SHIFT))
+			/*
+			 * Don't shadow PDPTEs that can't be used to translate
+			 * addresses, accesses through such PDPTEs must fault so
+			 * that KVM walks the guest's page tables and injects
+			 * the appropriate fault.
+			 */
+			if (__is_rsvd_bits_set(&w->fmt, pdptrs[i], PT32E_ROOT_LEVEL) ||
+			    !kvm_vcpu_is_visible_gfn(vcpu, pdptrs[i] >> PAGE_SHIFT))
 				pdptrs[i] = 0;
 		}
 	}
@@ -5577,6 +5584,8 @@ static void __reset_rsvds_bits_mask(struct kvm_page_format *fmt,
 						   high_bits_rsvd |
 						   rsvd_bits(5, 8) |
 						   rsvd_bits(1, 2);	/* PDPTE */
+		fmt->rsvd_bits_mask[1][2] =
+			fmt->rsvd_bits_mask[0][2];
 		fmt->rsvd_bits_mask[0][1] = high_bits_rsvd;	/* PDE */
 		fmt->rsvd_bits_mask[0][0] = high_bits_rsvd;	/* PTE */
 		fmt->rsvd_bits_mask[1][1] = high_bits_rsvd |
diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmpl.h
index 939a10fc1110..53cc1720b405 100644
--- a/arch/x86/kvm/mmu/paging_tmpl.h
+++ b/arch/x86/kvm/mmu/paging_tmpl.h
@@ -359,6 +359,11 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 		trace_kvm_mmu_paging_element(pte, walker->level);
 		if (!FNAME(is_present_gpte)(w, pte))
 			goto error;
+
+		if (unlikely(FNAME(is_rsvd_bits_set)(&w->fmt, pte, walker->level))) {
+			errcode = PFERR_RSVD_MASK | PFERR_PRESENT_MASK;
+			goto error;
+		}
 		--walker->level;
 	}
 #endif
-- 
2.98.0

