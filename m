Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935267;
	b=fCisTo8Z1v+vDZM8BKG2KSeSgyYoczJjsMrlNjvGiXOw/AIB+mZfCLdHFFSlcYoA2y4p
	 TfVlx7I5YLoIaKKe7VEJ0NTJDXcrRNDzy+7im0L4EoeGu63OrGhoOrN9e9/aO0nGI94No
	 G153r7PIsxmcU1HAz8xRVkymKbVBfxFv2ffpwP7aq7orzowPjlo7F4sLo7h//6SHPLOjI
	 8mzZySxDVCpTZ55z33oXa3bwp+id35YWTP9VvHZmkswic8wSCjRkrkaKcLQUgfW6tYsVn
	 7++mhKGwp0h+6yqGm+03mITXyGwt3oYeJyn9TpYbLCOEkNKCc7EWrfa591H+l/5vLrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935267;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dUGvTPDCNgCX625EalEc40B/hqMzY15uGi9DssInDME=;
	b=rmWOvO9VFc5bnM2IyYsRbXCq6kHjahgIcdED0RWQa2pSnlPMD8QbnPjDD+zyRO2NqpDC
	 7LeJqiu3nEGLETjBeiftoO0Df215Ab0tfzV6pUUNDSHlpfnoP6mO6khhixkZs50psPiuh
	 +tGDOfh8Po8QFgSaAvVplo3TSHZI4WYUxmIu2BxAbPV5wVfxLyIpKNSI8BE1X/Ht5Byd+
	 iNEU6kYW9TntFmCVnXNdwbVz6NSj9xBnb65xWvoSI/V3G+uH2H8i1GXBQnjZVRqw/FnWL
	 gDWqCqMtbD7XGOeCeagKugxuZidLfaur7e1Rr11Kr1vY9rVoOCtaSgCKSQNkwGIVlzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeDtV0zo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E73606A681
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 20:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeDtV0zo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B71051F00A1C
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 20:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935266;
	bh=dUGvTPDCNgCX625EalEc40B/hqMzY15uGi9DssInDME=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AeDtV0zok2xyFMmYmsLZEhLoOnPwtyqakd+qZLAw8dhyfQg7KvdpVSPc7BZGpCaRU
	 A/GS06WNRNz3zTw+50J4omjD7GjmRxVEYffNUt4wA8E83pvuNn+Jw1RAJ/1crGynu+
	 VApSqKQmTnPThUCQzwQfPzVFVIFkAOY8Yxviqp6Hiy5YVlio6dCvhkWFF7EnYSkAIZ
	 Bx1kFlr9L8ANHbGjYNggFtFqVKPXIokkHC4eHCitF8RMjEvJCsLxr+3nqwcnJvCycE
	 jB7YabKdHYKqpnx810y/QhIWbn+vakaz82tiQZNHwliQusKfo7dMRzZFGKsnm5178q
	 JdO29bOT9wyNQ==
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so2537686a12.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 12:41:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGcVD3z+hwE+T4B96luVk97/lRP0FFOFKgv/ZK3IDhuwlaNdeh2qx1SqOASYxaFf4n7JCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyI1juHWqDvFvDhkZNgbWGu71XPXpDGcgl8ltTi9/n6ZRglZug
	duOP31JNin8hiH8q6nDazaGkVlKOy9OZKANJExt/quahnWocUTRfXifpE2XOb4Wnm7AbN7O0b4Z
	4qwe/AaQUha1IVYhrMRRH8oTnbn33/R8=
X-Received: by 2002:a17:907:9693:b0:c4c:9abd:7373 with SMTP id
 a640c23a62f3a-c55d2536a63mr11452466b.33.1796935264921; Thu, 10 Dec 2026
 12:41:04 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210200303.769043-1-yosry@kernel.org> <20261210200303.769043-3-yosry@kernel.org>
In-Reply-To: <20261210200303.769043-3-yosry@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 12:40:52 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPtB1USP0pQ1SrSgWOxbFv=5impiV3i+AimtM0TXoAn5Q@mail.gmail.com>
X-Gm-Features: Aa3M54rLm5OHdy0zgLd5BZ3BtyGu3BgYGxYrCYDXSObe28aVmDMqigDAvJmOQqc
Message-ID: <CAO9r8zPtB1USP0pQ1SrSgWOxbFv=5impiV3i+AimtM0TXoAn5Q@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] KVM: SEV: Clear per-CPU ASID->VMCB tracking on VM migration
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:03=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> Clear per-CPU VMCB pointers for an ASID in sev_vmcbs[] when the VM is
> migrated (via KVM_CAP_VM_MOVE_ENC_CONTEXT_FROM).
>
> SEV tracks last used VMCB per ASID per pCPU in sev_vmcbs[], to flush the
> ASID when switching vCPUs from the same VM on the same pCPU (as they all
> use the same ASID).  When an SEV VM is destroyed, sev_asid_free() frees
> the ASID and clears all the VMCB pointers in sev_vmcbs[] on all pCPUs.
>
> However, when an SEV VM is migrated, the VMCBs of the source VM are
> freed when the VM is destroyed, without freeing the ASID. This leaves
> dangling pointers to freed VMCBs in sev_vmcbs[]. If the same freed page
> is re-allocated as a VMCB for a VM using the same ASID (e.g. if the
> destination VM is migrated again), the tracking can miss that the ASID
> is now used for a new vCPU, leading to a new VM using stale TLB entries
> of an old one.
>
> Refactor clearing sev_vmcbs[] for a specific ASID out of
> sev_asid_free(), and call it in sev_migrate_from() to clear all VMCB
> references for the VM's ASID.
>
> Note that resetting the tracked VMCB pointers is always safe. It can
> cause extra TLB flushes, but never missing a flush.
>
> Since sev_vmcbs[] can now be written/read concurrently from remote CPUs
> (e.g. a mirror of the source VM can be running during migration), use
> READ_ONCE()/WRITE_ONCE() for accesses.
>
> Fixes: b56639318bb2 ("KVM: SEV: Add support for SEV intra host migration"=
)
> Cc: stable@vger.kernel.org
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Reported-by: Ulfar Erlingsson <ulfar@google.com>
