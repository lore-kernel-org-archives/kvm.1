Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777953;
	b=UmTbCtOsAI8a+J7MjrsBnMubRekkEI9YkxCy+rlwFZDDgZG3BhuC4H1bzzt9CLWa+VyB
	 RQuff3uX+EGpenBvAy1MXvFhdCxbBvhrfQsIx1vBCS7RCxmRZc68TeSuYEr0rJBbJVv7Q
	 qeD6vROQJraNKZzL3LooYlcwQ5HIL4XAiiaK4hyvuFGzgTx0zaq0BR2g9eIKV9LGTAlRx
	 3MbFdCcBgY88m8i+PMRd9RxSZYjK31XqEQqVrW/WZRut+eufMJWNOEtG3guwHqKwiyhns
	 ggVXvRDZsyWW0mEXssoIzoquefD8OZNSAXEfN+m1IP434VBJpKTnxw6szRNSJPmmywA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pqDmtCMVmfhg0aOzETzDu7qAsfhrGCFXboyRq1sdfAA=;
	b=16g45tw536hlKKsSOsFnTCX+Qes/t08Lu3eHSLSgk+wEmj/+y5sPCWjxtY2M0/i4MMQv
	 dzwSHwavhAf9hfDG0gqFHTo4IqJDH3IQ91yv/xbf4LJ73y1YVzWKAx8xcNcbmRoojvhPr
	 tTvDiQRMFj9g/lkClKAfrEJDO44K0eDvJ5O8lxpjtBPPb5LKjZTH9FHJy9F48Y8T2FyIo
	 oQ/zSmGX9YfkhzT4QXqxFJxkhx62XB+hPJcNd8R8wGTWo+SFvZK4jzh+Bn7XpKKBgUfA9
	 KmUWX19zLCuyl3Bm4sxTLHXeerK376KkvGZoryXKcahaloSITojLGywpYHIWWdvTjGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/gwEjzs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D21E60A263A;
	Wed,  9 Dec 2026 00:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/gwEjzs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1615B1F00A15;
	Wed,  9 Dec 2026 00:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777953;
	bh=pqDmtCMVmfhg0aOzETzDu7qAsfhrGCFXboyRq1sdfAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F/gwEjzscUls/uoDUO//9YTzqwwi7hx/+1IQ/KXN37iv2o++8M+C4j3JdpFOw6stQ
	 oKiQBPIkjwtBzCdjJjl2ZzbTNvurOSyQ+l4IjHcr9EsCbERbnxzvZCrkZEGD3d9qSo
	 OnFiU6S/ncyHDIZHpscTkJVZqeGEhjr5ka1m99hDbiUyvJcG6UWY5Wjb0Vnoxxp6dg
	 6BOmntwK0QV2ASC0dqiayfx0/Bu4jSqW+lSL3IoxRxF68ONJmm2a8DVcwclYUJWpdz
	 5tH3xNStSgkBqryhfwTZdrEwnOj1WJlG1lYf3WWJc4YwTDPHPjG36I8aO9zUzd9xsW
	 3HyLjcvnV9mmg==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v4 09/27] KVM: SEV: Explicitly initialize the per vCPU ASID on SEV VM migration
Date: Wed,  9 Dec 2026 00:58:44 +0000
Message-ID: <20261209005902.2515312-10-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209005902.2515312-1-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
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

Explicitly initialize svm->asid on the destination vCPUs as part of SEV
VM migration, before calling sev_init_vmcb() to make sure the per-vCPU
ASID is initialized before the VMCB. This is currently unnecessary as
sev_init_vmcb() initializes the per-vCPU ASID anyway, but will be needed
when the ASID initialization is moved to vCPU creation.

Add a helper function for the ASID migration as more changes will be
needed with incoming changes.

Note that svm->asid is left as-is on the source vCPUs, even though the
ASID now belongs to the destination VM. Clearing it would be a nice
hardening measure, but it is not as simple as clearing src_svm->asid, as
the source and destination VMs do not necessarily have the same number
of vCPUs (e.g. for non SEV-ES), so NULL-handling would be needed in a
couple of places. Leave it alone for now.

Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/sev.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
index 9650d7d583361..3707ba70c801a 100644
--- a/arch/x86/kvm/svm/sev.c
+++ b/arch/x86/kvm/svm/sev.c
@@ -2032,6 +2032,12 @@ static void sev_unlock_two_vms(struct kvm *dst_kvm, struct kvm *src_kvm)
 	atomic_set_release(&src_sev->migration_in_progress, 0);
 }
 
+static void sev_vcpu_migrate_asid(struct vcpu_svm *dst_svm,
+				  unsigned int asid)
+{
+	dst_svm->asid = asid;
+}
+
 static void sev_migrate_from(struct kvm *dst_kvm, struct kvm *src_kvm)
 {
 	struct kvm_sev_info *dst = to_kvm_sev_info(dst_kvm);
@@ -2096,6 +2102,7 @@ static void sev_migrate_from(struct kvm *dst_kvm, struct kvm *src_kvm)
 	kvm_for_each_vcpu(i, dst_vcpu, dst_kvm) {
 		dst_svm = to_svm(dst_vcpu);
 
+		sev_vcpu_migrate_asid(dst_svm, dst->asid);
 		sev_init_vmcb(dst_svm, false);
 
 		if (!dst->es_active)
-- 
2.56.1.987.g2ec0ab4260-goog

