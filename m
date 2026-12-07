Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664007;
	b=vXg8Dqzmvp4HOCNRzCtGUW1CVI7Ujj1lvDnnUaEhyPD9oQSistRfUP5tswd1xtHtFXWb
	 4+VxtrzklQy7R+zjs8cQu331DOfHNQ4ahA2El8JmbZrN0j2R2mkSdL4sjIbgLOMJ7UEBa
	 H5e3LBZOLCx3yWqf4xIASVrUSTvJ6UD1w9iVTKtaI+YFfamsJ4MKD2413LbphrSMDG9HQ
	 q6Z/moTzQ9q1KKwmLUpw/R4AjYlmDh6XPlfE8P9t0O0rDupNeEM7GeFP16lMvtvEjgszr
	 /hOpIyEkR8KusYUmUnz0kLP14HbwfjmYSFGXmFWjLCjqVgUKjxZk7ddfcDJg5Y+phfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Reply-To:Date:Mime-Version:X-Mailer:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FS4lZaDhsj9snV6izXayBFt39k52D76zDB7CLIsg7eo=;
	b=DYxyhvC00tEStmn2MNiycsP/aTI0557EinzsoorpqquHbiXJmZ8KStqB0hwPBW6HUTLJ
	 sFBHlsFNd8Vn77qJeXd4pGl5KBUurIKdT8Xpit9diEbxuXgEYj7v87Erp8eaboVHNFVBy
	 8BQwDPFah45Yaz7E1zKcTOiMblVj3yRjHMG4HB05wPXKCVv91OJVj3nwUjHMklWpXp8C1
	 HMjEfcoTjqI+tf730w3i5Ulei+Dd7x62yvagkR1cYX/lWLty9cF6pNSOmUN6XMqR5f38l
	 Xb5N0JIBJAAworldNM+g9z2uMhJfnJ8Oq4pCiTTptIHn5gpMGaIR84wXEp20QxnKy7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CBhss8EU;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F05606A33C
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 17:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F05606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CBhss8EU
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f045e399acso35645475ad.2
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 09:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796664006; x=1797268806; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FS4lZaDhsj9snV6izXayBFt39k52D76zDB7CLIsg7eo=;
        b=CBhss8EUPP44yD1/kn4Ac0BzomC/SRaaut/XPfch0tJlnnratqkOEzH8f/sznb9pE0
         bEcgAOMRhz1cSHo5aQgBHye973XAxifXaikqKf8YKlvL1DdnJd7rW8j5BNQ8ajp8U4oo
         FCbCxVP/0ALAHaLkUh5yr/qs3FqdH9L3NpuBGyCYjp4QSYdnppullRPM9LHEYTkiwPXZ
         dypbHvgkL7IUx2GncTSl8K/DRoWfYtdIN5TloT/4cJw+W+TO9klVjcPT8aCBCe/2MKDn
         4aCUQM6g6coI8jwQ6y0ct0VynRE00a5MO1sG/rvKIKPNkkqqbzRa4QvZNWoty3BfBf6/
         RSig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664006; x=1797268806;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FS4lZaDhsj9snV6izXayBFt39k52D76zDB7CLIsg7eo=;
        b=RGhHeaT4RnJKJOt0ykGpdg6WI/SzBr54dYo6YHIkVt6rwr8Ojo9KV94Mjqcpy6bAJw
         SL8aUhdT/pwD8lzTCgGajpbV6VkEy54t6rqbKNgugYS9so12gvPv+85kziRoEUtxJOF6
         n2on3Vsq57OJQCyW/Ji3zuPBC7zOeCKMZnASK9k6M7mpORlz8+swhYGR+WVPWvi+FPj4
         P2t7LVKB37KeYHoUsfC5cfKdSjtBGCxCKeVKVYQdAdxnHjO0eNWAakOC8cwxf1XLKG1B
         bpy0HXajSSU7GkBQ0nxwEz51Xl8PbbcVMZQw1RHHzs21kMXgiS91smFELa3esW8ExcL5
         fdtA==
X-Gm-Message-State: AB4q+uG6mTE/C0h5dQIurC+nttZ0e91ZYngCOpgj5crOmHg+onbspc6n
	4mIbSECWzajkO5FrlUX+BdVQDyiGkcVmrGCQVI/dzEO1KNvogiWRlp3YzrYRxjEtg8x4Nhh1IcX
	fayGHZw==
X-Received: from plha14.prod.google.com ([2002:a17:902:ecce:b0:2e9:84f0:65ba])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:dacf:b0:2d7:107c:917b
 with SMTP id d9443c01a7336-2f1b9bec464mr112179905ad.0.1796664005728; Mon, 07
 Dec 2026 09:20:05 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Mon,  7 Dec 2026 09:20:04 -0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207172004.23429-1-seanjc@google.com>
Subject: [PATCH] KVM: x86/mmu: Document that skipping roots when zapping
 children is functionally necessary
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Expand mmu_page_zap_pte()'s comment about recursive zapping to explain that
skipping roots isn't just a performance optimization, it's functionally
necessary since roots aren't accounted for in the return value.  Update the
comment about said return value to more explicitly describe what it tracks.

No functional change intended.

Signed-off-by: Sean Christopherson <seanjc@google.com>
---
 arch/x86/kvm/mmu/mmu.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index b122061b1fab..3a8506e49286 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -2719,7 +2719,7 @@ static void validate_direct_spte(struct kvm_vcpu *vcpu, u64 *sptep,
 	}
 }
 
-/* Returns the number of zapped non-leaf child shadow pages. */
+/* Returns the number of child shadow pages that were added to invalid_list. */
 static int mmu_page_zap_pte(struct kvm *kvm, struct kvm_mmu_page *sp,
 			    u64 *spte, struct list_head *invalid_list)
 {
@@ -2738,6 +2738,12 @@ static int mmu_page_zap_pte(struct kvm *kvm, struct kvm_mmu_page *sp,
 			 * Recursively zap nested TDP SPs, parentless SPs are
 			 * unlikely to be used again in the near future.  This
 			 * avoids retaining a large number of stale nested SPs.
+			 *
+			 * Don't zap active roots as they are obviously in use,
+			 * and doing so would create an unstable list without
+			 * communicating that to the caller (the root would be
+			 * deleted from the list of active pages, but not added
+			 * to invalid_list).
 			 */
 			if (tdp_enabled && invalid_list &&
 			    child->role.guest_mode &&

base-commit: 73babb8397f9ace7df58c591966e11d176edb5d3
-- 
2.56.1.987.g2ec0ab4260-goog

