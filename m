Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461559;
	b=Rc/+0PWLO6yR3228i6aX4gSGe79Qe6VZAyTHfEyxjk0N9Ny4wlHVN/yNmwfFATbe1tkn
	 xneGYGtTiiWxLPcDGB3kfBapRS3eDnljopdQXzU671Engl+At9WjNda2IftpV+2+YCkiE
	 6XARN2Cb+O9awHt7F5ev1HILHXIzaAPLCstAVAYOdJs0XjXBQqUeTWLGW6NsCk/OIe1FE
	 poH796G+tbZun1eJbdYZllV8BzQnQNcQlETWFryYHI5kaKy76+fMS31xkSXV2XKWkMFu1
	 8s+rt/U8j48vgojyrVZq/SWjTXBRP1nB9Okz+lXVD+rS18zd0ycr03UCcyxdzD1dqew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=m6T33h2zIioMzfEbR4064bujtx7EkUvRLJnvNnkfXpA=;
	b=IS32wewWuQUVWn+9hcm9EcxNkWusifo+z9D/tkeJ3oZ9RRPuNRf/Q0kshBpEcvBe01IG
	 QG1gDQv0sU1cfkoka3joh4z3wm4/E0XynvhRBEuQ/D80K1rx63WTQNwJ7bJMit2n0tpZK
	 hKsR7DBWBUII75PRZtZY7YaQ7Yt2QL7FzJpZMr9nvVkw6PjuDvx4Sd0o7/0t96JnSspXb
	 6WLG899wboJCCBfED+PufA5YRQQ/tSo2zC7bAAaFzQbDZ+kC6J2WZDkZFdzmSC67vrJ/o
	 askO6RbTAJMAeh7kb9sqsfKiiH77IHXMi+EimBnFpidE+blhA1dblp2JhWM13qF2KIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dlRkfxzP;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DF1606A327
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 22:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95DF1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dlRkfxzP
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862b2e1885cso58477a34.3
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 14:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797461557; x=1798066357; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m6T33h2zIioMzfEbR4064bujtx7EkUvRLJnvNnkfXpA=;
        b=dlRkfxzPMPdVytLAL+Xzli5o7iee931lkxLOLBEohMIjAwKnKqq0gG/MdQKM1CwJz8
         6l4ALZuJcxeIrA9U9Q5F1U0jXz5lIQFDRMkDFoJ7ZXW6TyhXWdbHx0yNlqJwrsRhZThB
         LzUHHzmhkAbrY845hIX6ffPcq/KIERbL/j3K05/zxBdjL8Tx7sWeYfE3a7VLeq7oOIp3
         3bgMIzpBswNl+DKA2afu23xLw7tYCY79nB4tN1M1rvhQsSqU0MzWx7ACztfxgbzd4JhM
         68nE6kSpGOUpg0bpz/FJNkNrRqk6/l1EBHrZycUycM84Q4AKnOd+bshyom4AOX7tjzZd
         ojQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461557; x=1798066357;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6T33h2zIioMzfEbR4064bujtx7EkUvRLJnvNnkfXpA=;
        b=wa4HQ5zZ7j/gxhKELnH4H9mFif9amULnc13fN+eEHxOk1vpMkvNk2ByS3WHzIylFeo
         7d3Vxe/UBW0KT19DPTSfmqVt/1CSkK0YZMW+IRcW1cZL9Qt16jISX9fl18YKyDbA42yJ
         OPdYoWyln7z/7kmShjBRx1gxLJux/KY0Ryh8VwK2uJxcRemD1PqbtM32t734DeRrj50U
         aQcw8MWRcRwrNUMzsy6FOeignyA43EETJ03VjUe0deKvbzNJEUkye9I4Y7KVg/Hr2poK
         dkmFZdlVCp63X0Z0lYp+RqfgO6LZrnNiqNi+ERuqUWqm5vsZd5ToMmTpOdgp+tcVqEKz
         P4qw==
X-Forwarded-Encrypted: i=1; AL+hErGxLrDyUfBqUBYkOe9piysTB7Ucs9NhibW8FP5btXBABL0DqU8E07JLzads2dAz5czVWr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhQGmYWycIQMRUAprHgeUHPf4qf1QhzCv/YH97IAASS82vfDSj
	vkoOayXpkuDMDg7QkxvnnJ4VGT7sticWrnft2Aig2cfPdeBkeH7btrTQj6RVesMSwz+Fgv8d3Q+
	XNEl2zQ==
X-Received: from ilei8-n2.prod.google.com ([2002:a05:6e02:61c8:20b0:54e:ab26:adde])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:5086:b0:580:2f48:858e
 with SMTP id 5614622812f47-58242568f6dmr2905508b6e.14.1797461557318; Wed, 16
 Dec 2026 14:52:37 -0800 (PST)
Date: Wed, 16 Dec 2026 22:52:15 +0000
In-Reply-To: <cover.1797456751.git.avagin@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797456751.git.avagin@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216225235.1537849-2-avagin@google.com>
Subject: [PATCH 2/3] KVM: Don't corrupt gfn_to_hva_cache if
 kvm_gfn_to_hva_cache_init() fails
From: Andrei Vagin <avagin@google.com>
To: Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>
Cc: loongarch@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Andrei Vagin <avagin@google.com>, Jim Mattson <jmattson@google.com>, 
	Yosry Ahmed <yosryahmed@google.com>
Content-Type: text/plain; charset="UTF-8"

A failed kvm_gfn_to_hva_cache_init() leaves the cache partially
initialized for the new range (generation, hva, memslot), while ghc->gpa
and ghc->len still describe the old one. The cache looks like a valid
cache of the old range, but every access through it fails with -EFAULT
until the memslot generation changes.

This breaks callers that use ghc->gpa to decide whether the cache has to
be re-initialized, e.g. the nVMX VMCS link pointer cache: after a failed
init for an unbacked GPA, nested_vmx_check_vmcs_link_ptr() fails a valid
VMLAUNCH/VMRESUME with the old GPA. It also breaks callers that keep
using the old range after a failed init, e.g. the Hyper-V VP assist page
after a rejected write to MSR_KVM_PV_EOI_EN, which shares the cache.

Initialize a local copy of the cache and copy it to *ghc only on
success, so that a failed init leaves the current cache untouched.

Fixes: 6ad1e29fe0ab ("KVM: Clean up __kvm_gfn_to_hva_cache_init() and its callers")
Cc: Yosry Ahmed <yosryahmed@google.com>
Cc: Jim Mattson <jmattson@google.com>
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 virt/kvm/kvm_main.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index be9f4cc6e2ed..a9f4bed8d816 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -3528,7 +3528,15 @@ int kvm_gfn_to_hva_cache_init(struct kvm *kvm, struct gfn_to_hva_cache *ghc,
 			      gpa_t gpa, unsigned long len)
 {
 	struct kvm_memslots *slots = kvm_memslots(kvm);
-	return __kvm_gfn_to_hva_cache_init(slots, ghc, gpa, len);
+	struct gfn_to_hva_cache tmp;
+	int r;
+
+	/* A failed init must not corrupt a cache that may still be in use. */
+	r = __kvm_gfn_to_hva_cache_init(slots, &tmp, gpa, len);
+	if (!r)
+		*ghc = tmp;
+
+	return r;
 }
 EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_gfn_to_hva_cache_init);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

