Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203127;
	b=39LyYYH/SzBgoObmor1w3U9M1Wd0txsl+nM2xa/puDElsxDZLncVDI/7TSIUqGTdMjFh
	 BWmBXg8YTfke+MI5LtH5ukZj2dCSe7SjSf16BvQ73Jgml2WSpGzOaC8ytgRXtTt4YJZox
	 weYubvmS4EUNeuP6RtOfnzyYGcoYh7pR+wLVi/dWaPPNIzynBGOJISez+0SvsxDBhGq4g
	 bQxSlgjpKfaTM1p5qlmb9E1Y1tcA6lhkGtLUUn4P+uCX4rDC06XSYD7NF67xNbe+1+vGT
	 3MRjGGaNSGDLMWQpf89bFIXhpQ20IUQJUCb7qTBfQAR89NA8gquA6/8k3+zeAkyyBMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203127;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G1t249PUEORIw4uk4u4bPKabfqpVUrc5gkGXDYJ+8d8=;
	b=bJYAyrJINv7YbArYNUrUx7JC60zMdAU9KeDUfw6hqxA4pkA5M5z02uo0FcmXqQM1p2SW
	 tR4A9EHKPMcnHvDrpBxlYvw8z0pO8K6IqB2XIVKb5y7oYfiiCi0k3E+9JPRzyaU67QMfb
	 CuTmj4ZZJhS9ljUgMaV1O+4TfiehCbnv4kyrVTawB1epuhk/cy0zrFVw9dttCsf3b/f7G
	 EHxuOh1Xj3FNI2STnT5ib7UDP1c7wKApJwB0NuV7Dp2//pQvmtd8vhQfemlisvm9/vFQL
	 UG5IbEN3tKUJj5l/2mo6/WLMcNPI4bUGvwg+iu71FAZhQoVJtnvjb3sqqPt+NVJ2kXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Q25YDvSz;
	arc=none smtp.remote-ip=79.135.106.104
Received: from mail-106104.protonmail.ch (mail-106104.protonmail.ch [79.135.106.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFE7606A31A
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 09:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Q25YDvSz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796203124; x=1796462324;
	bh=G1t249PUEORIw4uk4u4bPKabfqpVUrc5gkGXDYJ+8d8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Q25YDvSzhe04Wam07YkQmjbS5xttKqS5u5Raq9Xe0mdRvw+rqQGLEFt5u0S6EOClr
	 l/3xhUz828eVa2w1gB+OHKBYhCcy5+5QaWQO7z4EP/pAUT2RUlb54k1n33RQ1J6uGW
	 KMor+e9SCfMq9rEZLm34kDofHr23RFW46TXwNqadtSJFzcUC1lcN1fp3xXYxzw8EZN
	 w0t7LfPPFNlt9lyTTWmKg9ycf38WyAg8nv8XxLcs4JowyW3wurZHCxd4Hpd5HXFlY2
	 trBGke3Ork9/iU1BJJK9pF5QgXEGuCJ/eoLfbnF9n7gWf3i7fXmAKis8g7vwdHW+6W
	 30nG+lu91T1jw==
Date: Wed, 02 Dec 2026 09:18:38 +0000
To: Paolo Bonzini <pbonzini@redhat.com>
From: kq5y <kq5y@proton.me>
Cc: Sean Christopherson <seanjc@google.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "Shu Takahashi (Velcore Consulting Inc.)" <kq5y@proton.me>
Subject: [PATCH] KVM: Account dirty ring backing pages to the active memcg
Message-ID: <20261202091824.25209-1-kq5y@proton.me>
Feedback-ID: 166749768:user:proton
X-Pm-Message-ID: fc53b2fad8b769cea3aeb16c406ddf99d4a0a294
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

KVM allocates each vCPU dirty ring with vzalloc(), which uses
GFP_KERNEL without __GFP_ACCOUNT.  Unlike other long-lived KVM
resources, the ring backing pages are therefore not charged to the
active memory cgroup.

Use __vmalloc() with GFP_KERNEL_ACCOUNT and retain __GFP_ZERO to
preserve the ring initialization semantics.  This keeps the vmalloc
address required by kvm_dirty_ring_get_page() while accounting the
backing pages to the active memory cgroup.

OpenAI Codex was used for source analysis, reproducer development, and
preparation of this patch and changelog.  The change was built for arm64
without new diagnostics, passed scripts/checkpatch.pl, and was tested by
comparing dirty-ring allocation before and after the change.

Fixes: fb04a1eddb1a65b6588a021bdc132270d5ae48bb ("KVM: X86: Implement ring-=
based dirty memory tracking")
Signed-off-by: Shu Takahashi (Velcore Consulting Inc.) <kq5y@proton.me>
---
 virt/kvm/dirty_ring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/virt/kvm/dirty_ring.c b/virt/kvm/dirty_ring.c
index 572b854edf740..d9949f264013d 100644
--- a/virt/kvm/dirty_ring.c
+++ b/virt/kvm/dirty_ring.c
@@ -75,7 +75,7 @@ static void kvm_reset_dirty_gfn(struct kvm *kvm, u32 slot=
, u64 offset, u64 mask)
 int kvm_dirty_ring_alloc(struct kvm *kvm, struct kvm_dirty_ring *ring,
 =09=09=09 int index, u32 size)
 {
-=09ring->dirty_gfns =3D vzalloc(size);
+=09ring->dirty_gfns =3D __vmalloc(size, GFP_KERNEL_ACCOUNT | __GFP_ZERO);
 =09if (!ring->dirty_gfns)
 =09=09return -ENOMEM;
=20
--=20
2.56.0


