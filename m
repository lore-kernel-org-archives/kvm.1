Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798289102;
	b=AZlP/f/+AZpCqGaj+lCcvMgh05gJ3dvdBq0R3byOxBtz3ZTg36qnNJ+K5a5Zv8JPb+1p
	 q1GYUfjP9YP8ZkWa0WraAyNh6Nn20jqM8ZI/gCAIARuXW/tevhzlQyjZstJQFzeDPBp+x
	 gUnknZMJAFISHMEA/Ldx1Q8yJRMGM3KP9M132Fc9JJdKtLpYWsKzDt1NdhS2tsBXChNh4
	 QQbMnDpjJ2njIEXR41M7SNIL4p2DKLZq12p6KfWACa3gQds53JJq17gMqHcpiSGTA1J+O
	 gYxyVIqhU7srU0MvVDnlzoPVekr031vE12tT6W3FYkrLrAKuorsbosHoZR4Mu/9dWnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798289102;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HD/bdOpZhfG5PrT2qTckEjLZhTvsroStoxyc7/4+OP4=;
	b=QymOpT0/uuKqySkdt5LINaEWX1By7B59+bev0l+i7X9rFIq/aGwv3/u0X2aYBxMNFdsG
	 rnRy0UQEn9e9GJCinLOdEoDwPM0aTZxCSuy1V6XGTLrRb9WqnFf/wj2jq9mJXBZXdRhhm
	 BPawcyEcZ3Y8AWPrmlSBe+8ekGdf/tJT/D1BL8xy7Hih+rmhHSN5yGIbDo8VAPnlTwLae
	 dY6iR6q5cmDsj8QFOeI15r6jNRYPdrt0DoKVvTO3CHioC5/itI8F+siTxXq8Aqrd/e1yg
	 TBGYZe6kHQHS9Xbdr1R28hb2yeE9dQVq9dGRz4EZVh6CpF3HEV1bmd9UfV0zF1BbFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ith5VLjR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D47606A31A
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 12:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ith5VLjR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4C521F000D9;
	Sat, 26 Dec 2026 12:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798289102;
	bh=HD/bdOpZhfG5PrT2qTckEjLZhTvsroStoxyc7/4+OP4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ith5VLjRqa3I2BwJl5BH8kHk3sgmj0msKd1a/IL2izfclekWEvhJsQTt5VzvVkUIu
	 l20npyAUZ9i+K4FIu0+7hRSvVEZL5KtMeRGRDWEZeEVnPnRDb6Ga0Jpetew/eroDAn
	 IqrshAv89v8xtH/HbQMAfIZQ0Odn2P1HVeKbSh7pTRDfs/2KHCTU6k8tQy9+OhWx18
	 p3d6pXkUtM363JW47r3YC9oV3rlD9WcMgNngMKdJWPPySp8UKeyRq1w8aTLxURsM/9
	 dwqB8ZSVk2CUp6BiAeQ9NR02ftlyASCfyJGYlDeuqJbD55NmNkLtnntU34YYcparHD
	 mTAuFkq46c5Cw==
Message-ID: <sashiko-outbox-288944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: selftests: Print effective kvm_max_vcpu_id after
 fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ankur Kumar Agarwal" <ankur.agwl.linux@gmail.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261226123911.17553-1-ankur.agwl.linux@gmail.com>
References: <20261226123911.17553-1-ankur.agwl.linux@gmail.com>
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
Date: Sat, 26 Dec 2026 12:45:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: selftests: main() prints fallback value under
  KVM_CAP_MAX_VCPU_ID label
--

commit 5c3f7388fe7338e02fc3cc73ee1665f42e8874b8
Author: Ankur Kumar Agarwal <ankur.agwl.linux@gmail.com>

KVM: selftests: Print effective kvm_max_vcpu_id after fallback

This commit moves the KVM_CAP_MAX_VCPU_ID fallback assignment before the
pr_info() calls in main() of kvm_create_max_vcpus.

> diff --git a/tools/testing/selftests/kvm/kvm_create_max_vcpus.c b/tools/t=
esting/selftests/kvm/kvm_create_max_vcpus.c
> index 22279c638d061..851f97cb10ef9 100644
> --- a/tools/testing/selftests/kvm/kvm_create_max_vcpus.c
> +++ b/tools/testing/selftests/kvm/kvm_create_max_vcpus.c
> @@ -39,6 +39,14 @@ int main(int argc, char *argv[])
>  	int kvm_max_vcpu_id =3D kvm_check_cap(KVM_CAP_MAX_VCPU_ID);
>  	int kvm_max_vcpus =3D kvm_check_cap(KVM_CAP_MAX_VCPUS);
> =20
> +	/*
> +	 * Upstream KVM prior to 4.8 does not support KVM_CAP_MAX_VCPU_ID.
> +	 * Userspace is supposed to use KVM_CAP_MAX_VCPUS as the maximum ID
> +	 * in this case.
> +	 */
> +	if (!kvm_max_vcpu_id)
> +		kvm_max_vcpu_id =3D kvm_max_vcpus;
> +
>  	/*
>  	 * PowerPC's PAPR L0 does not guarantee KVM_CAP_MAX_VCPUS when running
>  	 * on pseries LPAR (nested kvm-on-powervm).

[Severity: Low]
Does moving this fallback before pr_info("KVM_CAP_MAX_VCPU_ID: %d\n", ...)
cause main() to log the fallback KVM_CAP_MAX_VCPUS value under the
KVM_CAP_MAX_VCPU_ID label?

When KVM_CAP_MAX_VCPU_ID returns 0, as on RISC-V where
kvm_vm_ioctl_check_extension() does not handle it, the test now reports
KVM_CAP_MAX_VCPU_ID as equal to KVM_CAP_MAX_VCPUS.  That hides a 0 return
and obscures why the second test_vcpu_creation() call is skipped.

Printing the raw capability value (or noting the fallback) separately from
the effective maximum vCPU ID would avoid misrepresenting what the kernel
returned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226123911.1755=
3-1-ankur.agwl.linux@gmail.com?part=3D1
