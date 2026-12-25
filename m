Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197600;
	b=eBH8rV0W8fk3E2HfQ9oYNny3+/Gch+/iK881NfXanziB0lOLvUZ1hxANR+GMydCyAAp9
	 RfaEdhhbD2SmpEmYQl/Abhy1JmzslZ8R2THJRLd7pt/WIl1ye81wLjkH7SDsw/PDM5jJr
	 lps45zyx/gf3op7YCpsd2dabcxB1lmUWPDeGKLtFk2ONFqqD/I0XnuQKlkMRnzxP7+N71
	 n3mm3tCRUmYA0RppFvfqm5QTUjbp8qFQ19FladlXp1+tHHlLqTSa9i8nDeRbP4d3LZX+L
	 oKnnIbxekRGEMX/lSvH8sq47gDDDvM6wvkzwcZXp4xKRt79TPI+r6Fqc7J4M+nCGDWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197600;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1Idn8b8ntNhikpjkmdS1ABabY+kTfYvIT10uAiUAfrY=;
	b=tmbAmlFsaJq8h6W0c9tyT2+4mml80cBNmZQPPVLMPKyGDrUUSvrQiLptfMyg8A3fzmk1
	 Cx/JTBlr/W2H1eM7QpMSBnr4UoiSPJheaoW0yGDETNGk/Gk0ZLGsZv+NTx0WIIQckUAOt
	 6KCdKa1BsiMQjpmLAY3svGO5x2FBHwkBERl/tQaV5zUHiFmXYqF39xYc900i5vAl/bNX/
	 Ix9mNpCDrRQSYne9bv27WosyJfEJQ9a8n0V/iuQnUQxoZwnQvE9rVFHCcAYWScnvdfU7x
	 BSqy1OLZK9OsWN2LnI9FsR7S/5gN6JHEwJbyLReRu8o9kHGrSGjYO7KNPV4AZ7WWC7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y5VmG39/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFDE606A31F
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 11:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5VmG39/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BA301F000D9;
	Fri, 25 Dec 2026 11:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798197600;
	bh=1Idn8b8ntNhikpjkmdS1ABabY+kTfYvIT10uAiUAfrY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y5VmG39/pRoWzOLExtTPNOoRmTM6gl1wNh0IrRPnpva5pVv96XrrKF0yQ5GGSXkcf
	 7I4kWXW4V2qIj2hg5d+rFDlJ9R8jlMkMIqgLgpYYCab+oL9QXIprBCme0UfUGkbori
	 xmKbDTvRjet1TNn/BSC2xVGn8AtmbQ/PGalTudHb8N5EaSj1RKw9BXz8i/w2Efnqid
	 Wim8Kw/WtbGdSVZhv8/gX59mxA3u3BMiwkz9ivHzfny8jK6a//fxHCpf2QDc7WdROi
	 6joCGOZ/5vLrkOGWUv13aspyEI+hfF6VA7p6Jc+cPJmYk3NDynL4dOimbSxUvUZ6zq
	 fzze4sUK+9/GA==
Message-ID: <sashiko-outbox-288188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: SEV: Don't trip the kvm->lock assertion if VM
 creation fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amirmohammad Eftekhar" <amirmohammad.eftekhar@cispa.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261225110921.4097463-1-amirmohammad.eftekhar@cispa.de>
References: <ayrtVxVdEcRNoHWx@seanjc-mac.roam.internal>
 <20261225110921.4097463-1-amirmohammad.eftekhar@cispa.de>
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
Date: Fri, 25 Dec 2026 11:20:00 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] KVM: missing mandatory Signed-off-by trailer in commit message
- [Medium] KVM: kvm_create_vm() clobbers users_count and drops refcount
  check on error
- [Low] KVM: commit message is an unedited reply contradicting the
  committed diff
- [Low] KVM: missing Fixes trailer for commit ba903f738249
--

commit b85fedc55efa6674059e2fbea0e11a0f5317a97a
Author: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

> KVM: SEV: Don't trip the kvm->lock assertion if VM creation fails
>
> On Tue, Dec 22, 2026, Sean Christopherson wrote:
> > Well that's just silly.  I can't think of any reason why the refcount n=
eeds to
> > be initialized prior to calling into arch code.  Handing out references=
 at that
> > stage *can't* be safe, as the VM is still not ready.  KVM needs to init=
ialize
> > the refcount before adding the VM to vm_list, but AFAICT that's it.
>
> Agreed, that's the better place to fix it.  And please ignore the second
> copy of my patch from December 25, I resent the old version by mistake.
> Sorry for the noise.
>
> I tested your diff with PROVE_LOCKING on kvm-x86/next 692aec42b449, in a
> VM on a Zen 4 box.  Without it, the splat shows up in 3 out of 3 runs, wi=
th
> it in none, and KVM_CREATE_VM still fails with -EINTR as it should.
>
> There's one user in arch code, though, which Sashiko pointed out in its
> reply to the resend: s390 sets a memslot in kvm_arch_init_vm() for
> KVM_VM_S390_UCONTROL.  Since 83e8d26455db ("KVM: Disallow setting memslots
> when the VM is being destroyed"), kvm_set_memory_region() WARNs and retur=
ns
> -EIO if users_count is 0, and the KVM_BUG_ON() around the call then kills
> the VM.  I only read the code for that one, I don't have an s390 to try it
> on.
>
> Dropping the count before calling into arch code on the error path avoids
> that, and it's also what arch code sees in kvm_destroy_vm():

[Severity: High]
This commit is missing a Signed-off-by trailer.

[Severity: Low]
The commit message is an unedited mailing-list reply that ends with a
trailing colon and contradicts the patch.  It reports test results for an
earlier proposed diff (deferring users_count initialization) rather than
this change, and it does not mention removing the
WARN_ON_ONCE(!refcount_dec_and_test(&kvm->users_count)) check at
out_err_no_arch_destroy_vm.

[Severity: Low]
This looks like a bug fix for the lockdep assertion splat on failed VM
creation.  Should this include:

  Fixes: ba903f738249 ("KVM: SEV: Assert that kvm->lock is held when queryi=
ng SEV+ support")

> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index 93bd8526ba8e0..1f9ac442e2c76 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c
> @@ -1306,9 +1306,11 @@ static struct kvm *kvm_create_vm(unsigned long typ=
e, const char *fdname)
>  out_err_no_mmu_notifier:
>  	kvm_disable_virtualization();
>  out_err_no_disable:
> +	/* As in kvm_destroy_vm(), arch code must not see any users. */
> +	refcount_set(&kvm->users_count, 0);
>  	kvm_arch_destroy_vm(kvm);
>  out_err_no_arch_destroy_vm:
> -	WARN_ON_ONCE(!refcount_dec_and_test(&kvm->users_count));
> +	refcount_set(&kvm->users_count, 0);
>  	for (i =3D 0; i < KVM_NR_BUSES; i++)
>  		kfree(kvm_get_bus_for_destruction(kvm, i));
>  	kvm_free_irq_routing(kvm);

[Severity: Medium]
Can unconditional refcount_set(&kvm->users_count, 0) silently clobber an
elevated refcount and drop the refcount-balance check here?

kvm_create_vm_debugfs() publishes per-VM stat files while users_count is 1.
A concurrent open can raise users_count to 2 before a later allocation in
kvm_create_vm_debugfs() fails and unwinds through out_err_no_disable:

CPU0                                  CPU1
kvm_create_vm()
  kvm_create_vm_debugfs()
    debugfs_create_file(...)
                                      kvm_debugfs_open()
                                        kvm_get_kvm_safe() (users_count =3D=
 2)
    alloc fails -> out_err_no_debugfs
  ...
  out_err_no_disable:
    refcount_set(&kvm->users_count, 0)
  kvm_arch_free_vm(kvm)
                                      kvm_debugfs_release()
                                        kvm_put_kvm()  <-- use-after-free

Zeroing users_count overwrites the active reference without warning, so the
later kvm_put_kvm() hits a refcount underflow before kvm_arch_free_vm() or
a use-after-free after it.  Falling through from out_err_no_disable to
out_err_no_arch_destroy_vm also writes 0 to users_count twice.

Keeping a single WARN_ON_ONCE(!refcount_dec_and_test(&kvm->users_count))
before kvm_arch_destroy_vm() and jumping past the
out_err_no_arch_destroy_vm decrement would preserve the check while letting
arch teardown see a zero count.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225110921.4097=
463-1-amirmohammad.eftekhar@cispa.de?part=3D1
