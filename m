Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010376;
	b=PzXUSkuDoLZ08vu3E3GaNeK8qCe2ygr5/golhrOhgoSXhu50dA1BeTkc5VDvvIGGWKVR
	 VXmN3FGc4jocWDdUgETEHFxIR+TkWQx57BnNXQaS9fnUzXJw00ukV7yKK3Gv5oHhb+4/a
	 IJIJYMZQcoYFc5IkvhypZtJCP9KoNYRxWL/bodR1Dg42DzPXyr8KEO2TInBjdPO3Mb872
	 yAww47jg1lnFqzOzB1JBpt1RVgiyxxwXoGlJhVYpBWO2BR222OeqWNKLJUTTAEZh4iGTb
	 7XBJEVMaVKsAZC/e6X4201hFi9b+6RuqrcGet7uHAnPQiWiWSbU6a4pJEWhq21akOZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010376;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5LAcv/GUNj6X+emHqx38VPImwlN9l9ZJw/oqF49m1Po=;
	b=UuOBXn3g3M+ppF8r5JL8N3VhKn9bhg8wTjPwI4mNv6PoyU0vrwK9lYXA6lbahvx4zOMV
	 7W5bEIUgsqJUxbzFyuJze3nsJ65aP505G16bxtqrVkNeFnGXBJakdwmzs/zkE3E6bvgUu
	 6v1DJP3kb2wmS7l7NFxDnQz3nT+UY2OeQXQBC0I02jK5AydrkWf0IvOIRfmDVKDXqXaru
	 ell0FwzKISMn3lxlsC+SLyDAXF/YWKkqEGeACYLLijEy85zyRhwTbH/WvMuFwr1KtxDhv
	 BXNdnnBftFiOt30SezipRu9alnAG6fIp8QVK6pVHQ0cP3wNOvCes+lff+tOP0tL28Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGU4EAB1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A31606A31A
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGU4EAB1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 357821F01567
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010376;
	bh=5LAcv/GUNj6X+emHqx38VPImwlN9l9ZJw/oqF49m1Po=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KGU4EAB1hy2MeldbJaMCufbEEU/ELkDTUIoN5Hf1WFvH8BOa+OuaT+grhlCLzBmH5
	 lN4MPf8LjMqBiu665hr0+E5UMF5k+pKj1x8LFufe3fteTj4XMW9+KQyol/RucwGEJR
	 HQrTL92lmow078mY25mfIbhrhdwbu5zjlgjxHs75SolH0NCt/79hiXp48+TxNc2ifC
	 7onFw/Da/eGMfbidOrqUKqrxKphyYHNtxGvycb3akMpkvsEAwE5zDwD8n4wkELv234
	 8WsiyPqM48hnA1oMniC9A26YnOKi+1Trgtkaa3t6xnOIWY2d1fIvKkC9cvYfm8ztEL
	 R75d/AfC26inA==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55410acdb0so181842166b.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 09:32:56 -0800 (PST)
X-Gm-Message-State: AB4q+uFEisYBHPLf3NmUt+kPS9Xq/xAN4Vc6luRHgfWoLFdG4nBF2lcK
	IpJ/2Y8/g2yGFO8NoVScWlo/8fM0TYtP84DuR/vW0AesjEo3jYIvJIgichFqdcy5MVrZsdXfwL+
	RmLs1m2fXoxDOVTeQhF1Q+su3EUxnq6w=
X-Received: by 2002:a17:907:1c8b:b0:c41:285a:46a9 with SMTP id
 a640c23a62f3a-c55d1514db2mr267688566b.46.1797010375020; Fri, 11 Dec 2026
 09:32:55 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211015352.332537-1-fuwenxin@linux.alibaba.com>
In-Reply-To: <20261211015352.332537-1-fuwenxin@linux.alibaba.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 09:32:43 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOW5r2XXuzB46nig6c3Hv5K5M2SfRMMLUyRhe=2DPmy3w@mail.gmail.com>
X-Gm-Features: Aa3M54oY9YdJ27-50nfGOoOhXyYdFxThdNciNCcR5SI_Ke-A-Q-7vMC9iSybqGQ
Message-ID: <CAO9r8zOW5r2XXuzB46nig6c3Hv5K5M2SfRMMLUyRhe=2DPmy3w@mail.gmail.com>
Subject: Re: [PATCH] KVM: SVM: Re-merge L2's MSRPM when recalculating
 intercepts in guest mode
To: Wenxin Fu <fuwenxin@linux.alibaba.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Maxim Levitsky <mlevitsk@redhat.com>, 
	Oliver Yang <oliver.yang@linux.alibaba.com>, Xunlei Pang <xlpang@linux.alibaba.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:54=E2=80=AFPM Wenxin Fu <fuwenxin@linux.alibaba.c=
om> wrote:
>
> Since commit 5a1a726e68ff ("KVM: x86: Use KVM_REQ_RECALC_INTERCEPTS to
> react to CPUID updates"), the recalc after KVM_SET_CPUID2 is deferred to
> vcpu_enter_guest().  KVM_SET_NESTED_STATE activates L2 from ioctl context
> and defers the MSRPM merge to KVM_REQ_GET_NESTED_STATE_PAGES, which is
> processed before KVM_REQ_RECALC_INTERCEPTS.  On the first KVM_RUN after a
> nested state restore, the merge snapshots the "intercept everything"
> msrpm01 from init_vmcb(), and the later recalc never re-merges msrpm02.
> L2 then runs with a stale bitmap until the next nested VMRUN, exiting on
> every MSR access that should be passed through.
>
> On real hardware, a restored L2 exits on every WRMSR/RDMSR FS_BASE that
> should be passed through, slowing MSR-intensive workloads by orders of
> magnitude.  The same staleness occurs when userspace changes the MSR
> filter while L2 runs.
>
> Re-merge the MSRPM at the end of svm_recalc_intercepts() when L2 is
> active, and mark VMCB_PERM_MAP dirty.  On merge failure,
> force_msr_bitmap_recalc stays set so the next merge retries.  Processing
> RECALC before GET_NESTED_STATE_PAGES would fix restore but not the
> filter-change case, and would alter the shared x86 request order.
>
> VMX has an analogous issue (RDPMC exiting written to the loaded vmcs02);
> it will be addressed separately.
>
> Tested with a KVM selftests-style reproducer: the spurious MSR exits
> disappear with this fix.
>
> Fixes: 5a1a726e68ff256f ("KVM: x86: Use KVM_REQ_RECALC_INTERCEPTS to reac=
t to CPUID updates")
> Signed-off-by: Wenxin Fu <fuwenxin@linux.alibaba.com>
> ---
>  arch/x86/kvm/svm/nested.c | 2 +-
>  arch/x86/kvm/svm/svm.c    | 7 +++++++
>  arch/x86/kvm/svm/svm.h    | 1 +
>  3 files changed, 9 insertions(+), 1 deletion(-)
>
> diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
> index 07554089ec05b..d83a49cfc86a7 100644
> --- a/arch/x86/kvm/svm/nested.c
> +++ b/arch/x86/kvm/svm/nested.c
> @@ -292,7 +292,7 @@ int __init nested_svm_init_msrpm_merge_offsets(void)
>   * is optimized in that it only merges the parts where KVM MSR permissio=
n bitmap
>   * may contain zero bits.
>   */
> -static bool nested_svm_merge_msrpm(struct kvm_vcpu *vcpu)
> +bool nested_svm_merge_msrpm(struct kvm_vcpu *vcpu)
>  {
>         struct vcpu_svm *svm =3D to_svm(vcpu);
>         nsvm_msrpm_merge_t *msrpm02 =3D svm->nested.msrpm;
> diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
> index 2dd05cd6b7571..1803736d4edcd 100644
> --- a/arch/x86/kvm/svm/svm.c
> +++ b/arch/x86/kvm/svm/svm.c
> @@ -1133,6 +1133,13 @@ static void svm_recalc_intercepts(struct kvm_vcpu =
*vcpu)
>  {
>         svm_recalc_instruction_intercepts(vcpu);
>         svm_recalc_msr_intercepts(vcpu);
> +
> +       /*
> +        * Re-merge L2's MSRPM if it was built before this recalc, e.g. t=
he
> +        * deferred recalc processed after KVM_SET_NESTED_STATE on restor=
e.
> +        */
> +       if (is_guest_mode(vcpu) && nested_svm_merge_msrpm(vcpu))

Can nested_svm_merge_msrpm() ever legitimately fail here? I don't
think so, and I don't think we should just ignore an unexpected
failure?

> +               vmcb_mark_dirty(to_svm(vcpu)->vmcb, VMCB_PERM_MAP);

It's probably better to move the dirtying into nested_svm_merge_msrpm().

>  }
>
>  static void init_vmcb(struct kvm_vcpu *vcpu, bool init_event)
> diff --git a/arch/x86/kvm/svm/svm.h b/arch/x86/kvm/svm/svm.h
> index cd3242811e430..24a699be38935 100644
> --- a/arch/x86/kvm/svm/svm.h
> +++ b/arch/x86/kvm/svm/svm.h
> @@ -547,6 +547,7 @@ static inline bool vmcb12_is_intercept(struct vmcb_ct=
rl_area_cached *control, u3
>  }
>
>  void nested_vmcb02_recalc_intercepts(struct vcpu_svm *svm);
> +bool nested_svm_merge_msrpm(struct kvm_vcpu *vcpu);
>
>  static inline void svm_mark_intercepts_dirty(struct vcpu_svm *svm)
>  {
> --
> 2.43.7
>
>
