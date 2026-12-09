Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779073;
	b=WQoFG7fUkM9xbPqSUBBVJC+SvC4z1T064u6QJzaTc4pTSvJ8ENY6ZGqN3gTonx7hd6W+
	 cc+TMDOWhxpfSJFgQdvJA3GbOTeFhFBY9OoA+oMgWTRA5HLpKZpC0NFeKD7uvh2pnIWbP
	 oQ8lBL3is2pTpzBwGrkzKuHyyQZDCPtHwIj3NJLsqwuiu/MJ/TmTjQNZKh2CBf4sQelzp
	 mPzO5/YEYIwW3GQlyiCNIPHkM8RNDDUiu05kJfi5iMGKJXLoKDIPQLswntMZLLI6VT6p2
	 dn9RYMlHxxdSrT9yNnCbmI0510BRGXb8cQOXrgMNM0gDhz4KPFd0B3PgKyGt8m9RD0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=86eQIEBUnjIc/ZjtGPzYRXtoxqRMzx8LhrhsGe1NYQM=;
	b=XRaevI6TqIBBlNL8YcsxGKmvzyrpkgGa/++TcoKv7rdnmme8jnlEqUJDheLuvhigtsx3
	 Ae+AM72fiVTEWjA1/as3MRUQXPQQp4OpNxCcX9a6SlVE7tIPIKg38Saka1ipT3LClFmRa
	 TxU3Zl8SqRvLBSHQvNDClbJwee8/dgbhNevQHwT/7J1CI0OmtwPbkvt1oa2O2a3P8HoaY
	 2XWmDpaXIyoJRXH/HCdphMCUs2ox/fzFi4V5lZcbsANsW1JJT1NPGREZTkKN3EEC7klbt
	 8sOAdU5ri5ejL91FrcEp2fI1ZDoTKgVNG30xNmvqs4Ogn39JBKbTk5+LDuqAoyfV0+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPyV8LGx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD2C606A689
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 01:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPyV8LGx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7068C1F00A12;
	Wed,  9 Dec 2026 01:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779073;
	bh=86eQIEBUnjIc/ZjtGPzYRXtoxqRMzx8LhrhsGe1NYQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kPyV8LGx92vV3/P1DZz4iyzL/tZa5oMWj80aFgBCrllBcSR3lLtJ6PVNAsL2PdkU6
	 /YOviO4Z2HlmhddM4uxShFnfGI4P8eHa6JbhgsIZT8WYWZW6ZmtVAsZVfGkkMtOXoD
	 6pxItXVhfFD3KLTdbTeYOUSUotMFZY1XH6Z5C6rVCnqf33NNOUfyIKhmW6ijORnBAw
	 mE3+CNMnqkN4szcLvyLe35uyw7AJLr4ztHQz3XPS36Y/QrWUq5We5SF3gYlMulIUAq
	 PPFQ5tORy9NwFZp4dWM9jd3wP6qnID6tKcnulpyBaxs6Am/JeVDRtpxMmfWIo1y0hu
	 kgjjgLhV/5Mbw==
Message-ID: <sashiko-outbox-257782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/27] KVM: nSVM: Add a placeholder ASID for L2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261209005902.2515312-14-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
 <20261209005902.2515312-14-yosry@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 01:17:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] KVM: SVM: sev_vcpu_migrate_asid() leaves freed ASID in
  vmcb01 in guest mode
--

commit e6d110612960107490b68b591df982915fdb26f6
Author: Yosry Ahmed <yosry@kernel.org>

KVM: nSVM: Add a placeholder ASID for L2

This commit introduces svm->nested.asid02 as a placeholder ASID for L2
(still equal to L1's ASID) and updates it along with vmcb02 on SEV VM
migration.

> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index 730da91665d30..5b63541f8bb98 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c
> @@ -2041,6 +2041,16 @@ static void sev_vcpu_migrate_asid(struct vcpu_svm =
*dst_svm,
>  	 */
>  	free_asid(dst_svm->asid);
>  	dst_svm->asid =3D asid;
> +
> +	/*
> +	 * If nested is already initialized on the destination vCPU, also update
> +	 * the nested ASID to match the new SEV ASID.
> +	 */
> +	if (dst_svm->nested.vmcb02.ptr) {
> +		dst_svm->nested.asid02 =3D asid;
> +		dst_svm->nested.vmcb02.ptr->control.asid =3D asid;
> +		vmcb_mark_dirty(dst_svm->nested.vmcb02.ptr, VMCB_ASID);
> +	}
>  }
> =20
>  static void sev_migrate_from(struct kvm *dst_kvm, struct kvm *src_kvm)

[Severity: Critical]
Can this leave a freed non-SEV ASID in vmcb01->control.asid if the
destination vCPU is in nested guest mode during SEV migration?

If userspace puts a non-SEV destination vCPU into guest mode via
KVM_SET_NESTED_STATE before calling KVM_CAP_VM_MOVE_ENC_CONTEXT_FROM,
dst_svm->vmcb points to vmcb02.

sev_vcpu_migrate_asid() frees the old ASID and updates vmcb02, and
sev_init_vmcb() then writes SVM_MISC_ENABLE_SEV and control.asid into
svm->vmcb (vmcb02 again), leaving vmcb01 untouched.

When the vCPU later leaves guest mode via svm_leave_nested(),
svm_switch_vmcb() activates vmcb01 with the freed static ASID and
SVM_MISC_ENABLE_SEV unset.

Because pre_sev_run() indexes sd->sev_vmcbs[] by the VM's SEV ASID
rather than vmcb01->control.asid, vmcb01 can collide with another VM
that reallocated the freed ASID on the same pCPU without TLB flushes,
causing cross-VM TLB aliasing.

Updating dst_svm->vmcb01.ptr->control.asid (and marking VMCB_ASID
dirty) here, and rejecting or leaving guest mode on destination vCPUs
in sev_migrate_from(), would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209005902.2515=
312-1-yosry@kernel.org?part=3D13
