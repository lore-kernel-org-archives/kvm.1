Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385332;
	b=eCi/ehW9M5KTufqn96lLLZxZZGoHLL3iQpOsJd+ewBkxZ+DFYU8vcTl8QThNZs24mCAp
	 83aF6n73CgQVHwiKLhAzHFymaVFgLAHY6ldW6eLCe8JhDUiMJiHpVQsG6jMvShgKxf95E
	 bvb47k5OU+M+VW2qVnQLRgjgK/w068PYpk/g43uN1wVLUQD8xo+3wGqG+kQpnObOFMhux
	 xiqylbzNgDqyvv7Oh/GztWqd5u7kpP+H0k909XJ/8msPn5mij/oL1p5ZgegUxk2nc3Ify
	 nmmOveIrHiX4piPnMr80z2bX3oQtJl9eu7VCSAZy5LkwHraY+RvTH0mxTLPr1N/ybeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385332;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BOjp7HBXyx1PH2QzxjIHk7Awjdh0SXw1a++NhQitgh0=;
	b=i9Ya99lM2CW7qB9yD4bMb6YJIJ4A4jblCDjI2zfZ6AeTfRtlm5g2JbeboHUiZ/hNi194
	 Kp+jsiYwS9wE0IRsQeTUdE80rgrBR+eo8/oQ2Gk4TJovwLWGgyOlWLiSgtoTNLN+a8zjG
	 WdhFR9bCs8r6+6EBZU2jXdpgEfcrl1pEjn3krsjklNvmGcISuFAyZ9o0egnmeEpyL/pOG
	 1+m0aLfzX2GZfoDmVenzu1k1OlhujESerVE32Op+YAYm5CevkVNQK34F7KUi1EusNJP3x
	 kw/c5E/BUmia0n14VOvLYP6AXhoRgbAnc/CcFVkBShnLIfQLmbts3++XPaVUwHbnPfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jE8y4mda;
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C298606A322
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 11:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C298606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jE8y4mda
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796385329; x=1796644529;
	bh=BOjp7HBXyx1PH2QzxjIHk7Awjdh0SXw1a++NhQitgh0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=jE8y4mdakRQS5LG5y8Fo9jFTFo3FVT6KGJX61guI4COYae3K4V43QGSJx10lOPH+b
	 1QRSG3bSlnrVZZ6zIOC1Y44IiQJcKuNKY0yuhk7ZEk+gGVC+2mwYQlsQIYKlzbfk4J
	 /sqIsqqpETp1IvRiU0oXSD3LKrh3+UAp/Dx2e0dEXZkZoQaxnKM7UWZ0JtJCE/LpyR
	 t1VzalYPvYnccofuGdADXBW1825B3aNy4dwfCNumHXt3zWH4mpoPhB3KjBzsSq4DBz
	 IwDMC+OVlo/QFqsO7znN9zZgYZeCbUEH/rGN3uPpV4n8TiufGJFu1FnogbhUjo+S8d
	 V93lYoEvS6Zpg==
Date: Fri, 04 Dec 2026 11:55:25 +0000
To: Paolo Bonzini <pbonzini@redhat.com>
From: "Shu Takahashi (Velcore Consulting Inc.)" <kq5y@proton.me>
Cc: Sean Christopherson <seanjc@google.com>, James Houghton <jthoughton@google.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>
Subject: [PATCH v2] KVM: Account dirty ring backing pages to the active memcg
Message-ID: <20261204115520.59518-1-kq5y@proton.me>
Feedback-ID: 166749768:user:proton
X-Pm-Message-ID: 73cab485dcab0334cab877c53c107684917e9c61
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

From: Shu Takahashi (Velcore Consulting Inc.) <kq5y@proton.me>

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
Reviewed-by: James Houghton <jthoughton@google.com>
---
Changes in v2:
- Preserve the full author attribution with an in-body From header.
- Add James Houghton's Reviewed-by tag.
- No code changes.

Link: https://lore.kernel.org/kvm/20261202091824.25209-1-kq5y@proton.me/

 virt/kvm/dirty_ring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/virt/kvm/dirty_ring.c b/virt/kvm/dirty_ring.c
index 572b854ed..d9949f264 100644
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
base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
--=20
2.56.0


