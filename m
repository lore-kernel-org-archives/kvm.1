Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514677;
	b=D7MsrzqXQV0oCePTydn9h/WNvQN/NCd8dNpK0HTDXmCqtYQF/Z/d8+hdrALIUNTjIG90
	 4Cs0CO6o6AebN2kUXK7qgFe7UBwcQpHpPsT0kj1/uFb5GCN2zgEk/C9CZwhr4ZKfmGcn4
	 3j764Eb96HrJHmcF3cbAAJ6LnmozGV9sLeKA2VnAgk8mm/nbvcwg3pJ+noWljcyao1/Vq
	 BhSi9wDMcfAzfROzjrN8kuxPpXTpyxQCZI4/2OLDzATSy8VDDMRJhL5b6vJ808kkJbb8c
	 RVSRQwaGWxLqTdjYfdzy+AIgELqNguK1g2FvV/DctjnrLxkaI4S6sjLLJW95P/8weWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OabLZwyE4gTCfN12TXd1etkoZDttSiOeTxTrs4zpt1I=;
	b=2ZCJ+ZAuyWD42CGDuFJf017dMx910XODv8PxdCsbO0NhCFHAbj9NMS6yaG5D0tEiJa8i
	 VDlx8+UmWtQNHeRYsSvaF3GJns8y1o+qEXKU/p3i6OK8Vp2r3+rVk7BEcMVDHMYDNGGEB
	 eSzETI2AtJ8dLl5D3gtG2lXNnzgKg638mLuI0OXekIGx73j0It1V5Gns+Wi/cIfpbobHE
	 H849osXjmoZewhTpuAptuFfBwU7VeGP0E8xp2uOHP/jcOj61We4+DVaxP/6VL8kVfBY+Y
	 tHRPQSyr48myRuyFufPYRkbNbMCtiUzVWb0R9q/FiPghXvdLds1jX5xuwR9GwB6hbUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohYvrMLx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038AF606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohYvrMLx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 819ED1F01566;
	Thu, 17 Dec 2026 13:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514676;
	bh=OabLZwyE4gTCfN12TXd1etkoZDttSiOeTxTrs4zpt1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ohYvrMLxw4Hte6C8kRUNW1C+2hsHfFbtMXn4EXpT9hiEITLezFl5e8ZMOcnddQuEI
	 KSxXrtBk9RSBWlJzpL3HeqPTpIauRZdDigq5d36lDXZ6yMg7oxxZDeYRN/E7N4zW4P
	 kddoHUhzrQmapRXMmTCUCkVpfMtCi/XE3DEz/Qe9PiAX79Ff7enx0ieJQzmFVT2JMR
	 +hHRBiPY1LNYXT2V0o5MOOnPIq3xye3sA7T1ZsZQY6s5aBWnxr2G1lGqpcdQ5gD36V
	 7JorZLMxerNtP0RCH7FUxmBDeubet2piQDSxU0ATw3GkJ/nOeAXCWxI/NVvzTZQD/q
	 QnoNU4f/h3LTg==
Message-ID: <sashiko-outbox-275374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] KVM: Let userspace lock down KVM_ENABLE_CAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Sauerwein" <dssauerw@amazon.de>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261217132631.62269-1-dssauerw@amazon.de>
References: <20261217132631.62269-1-dssauerw@amazon.de>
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
Date: Thu, 17 Dec 2026 13:37:56 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] KVM: KVM_CAP_LOCK_ENABLE_CAP UAPI omits bitmap size parameter
- [Medium] KVM: KVM_ENABLE_CAP returns -EPERM for cap >=3D 512 on unlocked
  VMs
- [Medium] KVM: TOCTOU race in KVM_CAP_LOCK_ENABLE_CAP allows bypassing
  lockdown
- [Medium] KVM: data race between bitmap_from_arr64() and
  kvm_enable_cap_allowed()
- [Low] KVM: missing array_index_nospec() in kvm_enable_cap_allowed()
--

commit 0d32eb16cab5bfa4829aec44b1da7ae3679180fe
Author: David Sauerwein <dssauerw@amazon.de>

KVM: Let userspace lock down KVM_ENABLE_CAP

This commit adds KVM_CAP_LOCK_ENABLE_CAP, which lets userspace install a
512-bit allowlist bitmap restricting which capabilities KVM_ENABLE_CAP
accepts on the VM and its vCPUs.

> diff --git a/include/uapi/linux/kvm.h b/include/uapi/linux/kvm.h
> index 8dff2fc1972e9..d1ca81ed3314d 100644
> --- a/include/uapi/linux/kvm.h
> +++ b/include/uapi/linux/kvm.h
> @@ -1000,6 +1000,15 @@ struct kvm_enable_cap {
>  #define KVM_CAP_PPC_COMPAT_CAPS 250
>  #define KVM_CAP_ARM_PMU_V3_STRICT 251
>  #define KVM_CAP_GUEST_MEMFD_MEMORY_ATTRIBUTES 252
> +#define KVM_CAP_LOCK_ENABLE_CAP 253
> +
> +/*
> + * See KVM_CAP_LOCK_ENABLE_CAP
> + * This effectively limits the maximum capability number. If increased, =
we need
> + * to make sure that KVM_CAP_LOCK_ENABLE_CAP accepts both the old and ne=
w size
> + * from user space.
> + */
> +#define KVM_ENABLE_CAP_ALLOWLIST_BITS 512

[Severity: Medium]
How can a future kernel accept both old and new bitmap sizes when
KVM_CAP_LOCK_ENABLE_CAP has no size parameter?

kvm_vm_ioctl_enable_cap_generic() rejects any non-zero flags or
args[1..3] and unconditionally copies sizeof(allowlist) bytes from
args[0].  If KVM_ENABLE_CAP_ALLOWLIST_BITS is ever raised, a future
kernel cannot distinguish an older binary passing a 64-byte buffer from
a newer one passing a larger buffer, risking -EFAULT or reading past the
end of the caller's buffer.

Passing the bitmap size in args[1] (and returning the supported size
from KVM_CHECK_EXTENSION) would let the bitmap grow without breaking old
userspace.

[ ... ]

> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index be9f4cc6e2edd..bfd16714b8e05 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c

[ ... ]

> @@ -4987,6 +4989,24 @@ static int kvm_ioctl_create_device(struct kvm *kvm,
>  	return 0;
>  }
> =20
> +/**
> + * kvm_enable_cap_allowed - whether @cap may be enabled on @kvm
> + * @kvm:	the VM
> + * @cap:	the KVM_CAP_* number
> + *
> + * Check if enabling a capability is allowed according to the
> + * enable_cap_allowlist bitmap. This bitmap is modifiable via
> + * KVM_CAP_LOCK_ENABLE_CAP.
> + */
> +bool kvm_enable_cap_allowed(struct kvm *kvm, u64 cap)
> +{
> +	/* Outside the allowlist's range, so outside what the ABI can permit. */
> +	if (cap >=3D KVM_ENABLE_CAP_ALLOWLIST_BITS)
> +		return false;

[Severity: Medium]
Should kvm_enable_cap_allowed() reject cap >=3D 512 on VMs that never
enabled KVM_CAP_LOCK_ENABLE_CAP?

Because kvm_create_vm() only fills bits 0..511 and does not track
whether an allowlist was installed, KVM_ENABLE_CAP with cap >=3D 512 now
returns -EPERM instead of -EINVAL on unlocked VMs.  This contradicts the
commit message and Documentation/virt/kvm/api.rst, which state that
behaviour is unchanged until KVM_CAP_LOCK_ENABLE_CAP is enabled.

Tracking whether the VM has been locked down and returning true while
unlocked would preserve the historical -EINVAL behaviour.

> +
> +	return test_bit(cap, kvm->enable_cap_allowlist);
> +}

[Severity: Low]
Should cap be clamped with array_index_nospec() before test_bit()?

cap comes directly from userspace in cap.cap, so under branch
misprediction test_bit() can speculatively read out of bounds past
kvm->enable_cap_allowlist.  Sanitizing it with
array_index_nospec(cap, KVM_ENABLE_CAP_ALLOWLIST_BITS), matching
kvm_ioctl_create_device() just above, avoids this Spectre v1 gadget.

[ ... ]

> @@ -5216,6 +5237,30 @@ static int kvm_vm_ioctl_enable_cap_generic(struct =
kvm *kvm,
> =20
>  		return r;
>  	}
> +	case KVM_CAP_LOCK_ENABLE_CAP: {
> +		u64 allowlist[BITS_TO_U64(KVM_ENABLE_CAP_ALLOWLIST_BITS)];
> +
> +		if (cap->flags || cap->args[1] || cap->args[2] || cap->args[3])
> +			return -EINVAL;
> +
> +		/*
> +		 * Copy into a local before taking the lock: a faulting address
> +		 * must not leave a half-written allowlist behind.
> +		 */
> +		if (copy_from_user(allowlist, u64_to_user_ptr(cap->args[0]),
> +				   sizeof(allowlist)))
> +			return -EFAULT;
> +
> +		/*
> +		 * Serialise against another thread installing an allowlist.
> +		 */
> +		mutex_lock(&kvm->lock);

[Severity: Medium]
Can a concurrent KVM_CAP_LOCK_ENABLE_CAP call bypass a permanent
lockdown here?

kvm_vm_ioctl() checks kvm_enable_cap_allowed() without holding
kvm->lock, and copy_from_user() runs unlocked before mutex_lock():

CPU0                                  CPU1
kvm_vm_ioctl(KVM_ENABLE_CAP)          kvm_vm_ioctl(KVM_ENABLE_CAP)
  kvm_enable_cap_allowed() -> true      kvm_enable_cap_allowed() -> true
  copy_from_user(...) /* sleeps */
                                        copy_from_user(...)
                                        mutex_lock(&kvm->lock)
                                        bitmap_from_arr64(...) /* locks */
                                        mutex_unlock(&kvm->lock)
  mutex_lock(&kvm->lock)
  bitmap_from_arr64(...)              <-- overwrites locked allowlist
  mutex_unlock(&kvm->lock)

If CPU1 installs a restrictive allowlist with KVM_CAP_LOCK_ENABLE_CAP
cleared, CPU0 still overwrites it with its permissive allowlist once it
acquires kvm->lock.  Re-checking
kvm_enable_cap_allowed(kvm, KVM_CAP_LOCK_ENABLE_CAP) after taking
kvm->lock and returning -EPERM if cleared closes the race.

> +		bitmap_from_arr64(kvm->enable_cap_allowlist, allowlist,
> +				  KVM_ENABLE_CAP_ALLOWLIST_BITS);
> +		mutex_unlock(&kvm->lock);

[Severity: Medium]
Does bitmap_from_arr64() race with lockless test_bit() readers in
kvm_enable_cap_allowed()?

On 64-bit kernels bitmap_from_arr64() expands to memcpy(), and on 32-bit
kernels it uses plain word stores.  Because kvm_enable_cap_allowed()
reads kvm->enable_cap_allowlist via test_bit() without holding
kvm->lock, concurrent KVM_ENABLE_CAP ioctls trigger a KCSAN data race
and lack word-atomic store guarantees.

Writing each word with WRITE_ONCE() or publishing an RCU-protected
allowlist pointer would eliminate the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217132631.6226=
9-1-dssauerw@amazon.de?part=3D1
