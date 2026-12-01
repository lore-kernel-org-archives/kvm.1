Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089987;
	b=R3NVM8u6c7nwh41fV0jnx36e1nxkKRJXU6ZTVKYJs2oRcHD2nCh1mDw63nb0i/RTLV23
	 X3jITLF/ipiY0fKPLHzikU8GkZeGIEbwqpL2AvnkxMDNZumKO4YD4mX0Q+/HLQVc3YdQ5
	 dql3MQGqh7MNlQKnKnqtxJCE6uDsJLr143XoiPQ76fH6MkVZFuqldW5/p8+2hNBYId7s3
	 /6OqReJ3SqiWJrGquvQBW1LGigfC7SZ3gfsCj6nFCS+WKvI0+yPP7vYxlakg4ROGRY+v7
	 mKT5m+uaRL9xMesqhKLScFWANwmRL/bN15cIUqNhBLUh9+CyUaZe/fpQ8dCzyXdS5zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mktINnEfME9eUaJdjpUPxDaooK2q9rIzqxcJ5LAlCrY=;
	b=StD6U/Ku+GoQ1TXwkLqlk81mPbPa27homZ2h3WRgg0XNTYBP5MIvVbPzQLMvlglUpSWI
	 86tfhGtYKvIpeXs0E/CifUFp/hOCTCRNAjkzbeRQZgFn+Q4hKNNj4+Iu/HVhJnssCCYHt
	 uEM1ntxZrETdblS4nOdjaLK/7Won5ymjw3B9Qzfw5pgPZTD4n7SDd2kzJ0zNRG0GZxcXy
	 OypGxphHq/LCsBQI+NBhWRO+Mpr1frkc4Dd8b1qkOTcuHnU0XXSxs4JUPaBKtC7ZdOtps
	 arleHG2HYM3oHV1v1bl/8CJ2454hd+jGPjFojtFYq0yLmFpdFopnp6JlJvdeDVj9ghA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5QtLpeH;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AB5606A32F
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 01:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93AB5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5QtLpeH
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso111955445e9.1
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 17:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089986; x=1796694786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mktINnEfME9eUaJdjpUPxDaooK2q9rIzqxcJ5LAlCrY=;
        b=g5QtLpeHFlvBv3kdG+JqgxO4lulS0hnRZBQmPQx63PGqtUu8u+GAzmG4LfdtFf8oMK
         YkmW90N5X9lvWD7bZxYGoJdOnrCSqtolOg0m9AtUdRqNPxG9E+SZAftjqs9F1eaEQluu
         0lu0dI9bVOEYXbLTvVmMluUEflajyrfLFnphsLlGqBsHE6nnHcSYNE7tL/Z6z3xuhBr0
         fTOe+R6B8SfnKGUPLjhmDGa3UgW3nxn3Ad46Hf1q7uafd69ULi6i+/J9mSiC2sdvnf/7
         XKr/j2ovc2hS8s5ptPwjAHN8yqHI6PVl5g9AM6PFZJNZnB9JVnkys4VqH3MrC0iIYx+9
         W5Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089986; x=1796694786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mktINnEfME9eUaJdjpUPxDaooK2q9rIzqxcJ5LAlCrY=;
        b=W6UHULQmD8P+ytJs5BF+Czun50ZlbepoK+xMAjsC18R1Gq1b47sJC9oU5a2ZZHcA+0
         8bvzV/n7DSFp7Lq14CZ+qSBnZPhZcxpwu9ApcQuCWNmhpPXZjMAviDOohyXNruZCXXTt
         7n7/MLL2A2gTTsmxZGGEXBo8MI/PCP3D32r4kipQNaohJaJdDtGy6VzhRrnqSTOHwVJl
         avKZDau35n5BgXSZzqOtGLZaj49/tGtM6xqxgoAefbpFTHWXVCtiWNIhYjENY+Q8fjrW
         zBauFDu0OqF0rBnEFj9cbIXAocpVFai193jJaDSAvuHt6OLaf7y/CtmFiRrVkNXdvAGo
         NN6Q==
X-Forwarded-Encrypted: i=1; AL+hErEXrqpQYiF3UUe1o73TbnQO/fxDTHi0jaPj43bw+HlxJlFZL98cWQP8BrlVQIISlHjgd7Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bwAs3M+GKqEQVp9rIk9Q9Nx1Q+NvyrZP8VrGRWO+MxLwJyTLj
	oQXC832SlmriA1iiJNFFvKK96qckNoEBO8ZMwNl0H/9JK4HXKfvRBQoM
X-Gm-Gg: AZFdTZfY6Pq+VVqdUcQ2pob6NHuCjUNZr0XvpSffqb81iqiVms1FuHIUD9yhKUW5dVR
	RWzUr7CT4vqR09lhr8qlB059iTNuTIoDl+w8JYOHghRAB4hv9Ai4FANOJ4faJlKwWdQxjzFRegM
	+XligL/8NYE3VaXgJpJ+8Wdn+bjzIveXP+FPf+GtIreEV9Mz9HazNJLu7LEfV1lBZPMmzKHExYx
	xRMBFw6YYvCJlw2Lt/2qAIFjAhqVQnOmszYXib94wCvWdybllIvypntI1aRW8Hg/8IGLR73i6aU
	PmeNuZPD8YGgo7jYhB5n04jfRxjCGzG2wmW09nfi1A+RLSWc8uRMvD2iPT9BAd7hTYYrZSqwYU3
	i4DyYm56giAh14tjzlpmqtsp3ToSZUvn9h1QCeu1FzyeIVYyJ/W1CHk+CPkuek/4N07cbxjVnsV
	FC61jgm3mMFVoZg3YeU/u/omCxndHMt7JGPWE3RgOl4WRCHjnB03wtv3sDsxF1Brj6RY7oGaNMC
	lZ2ocV24hFkRQZ1zIZZYu6Gm1rGGNE5Px1YaTWKV0VakU6htT2LduRWZtAhXtSxBTX+vBJKzTur
	f0TrGDsu74kOsHMG46XQJVCA+AANbnIBt4jPqB/Utbg/79xQxXL5kR88KoM=
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr718848065e9.17.1796089985849;
        Mon, 30 Nov 2026 17:53:05 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:05 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Subject: [RFC PATCH v2 12/43] KVM: Check struct kvm_run against PAGE_SIZE_MIN
Date: Tue,  1 Dec 2026 01:51:44 +0000
Message-ID: <20261201015240.1017259-13-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PAGE_SIZE is not a compile-time
constant, so the BUILD_BUG_ON() in kvm_vm_ioctl_create_vcpu() that
checks sizeof(struct kvm_run) against PAGE_SIZE cannot be evaluated.

Check against PAGE_SIZE_MIN instead. If kvm_run fits in the smallest
possible page it fits in whichever page size is chosen at boot.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Reviewed-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 76729ec02c8773a6f44897c7629f594ab451312c)
---
 virt/kvm/kvm_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index 83e727bf6452..794f41a2d052 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -4294,7 +4294,7 @@ static int kvm_vm_ioctl_create_vcpu(struct kvm *kvm, unsigned long id)
 
 	vcpu->vcpu_idx = -1;
 
-	BUILD_BUG_ON(sizeof(struct kvm_run) > PAGE_SIZE);
+	BUILD_BUG_ON(sizeof(struct kvm_run) > PAGE_SIZE_MIN);
 	page = alloc_page(GFP_KERNEL_ACCOUNT | __GFP_ZERO);
 	if (!page) {
 		r = -ENOMEM;
