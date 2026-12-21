Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864179;
	b=pf9GXGBM3a+nco0TW5JFIE4l2VBoV7WVORc7PEdHwTHMV3u6ELDrnaFZgRBcYH9b8S+v
	 p7q5uHkKbcIAOd8bgcbROqmKkRUJo8KulBfd9wjTmRIBB/e5Qwe8fLLZ83TG0E0pWYgSg
	 aA1vLICyfpwt5nnlBWEgz3VL9PYXesPE6cPiLcS9JdrR+VMjqLGiEmInkUXIhbfvwvUJs
	 LB5EdKvJ0imsWaeW1L+pr2L7XJvMwgsF2+MC/AWmq+LkLrptlO5U1BA72QjhcuhTymq/B
	 ukdOMyxXRbXL3OdwHPQIr1s3zNcZlS2KpwiH5mFQHvNdoJ86Oq46jYmQNtS+Dj8ZGhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OyEw+LN52pQk2SxgH7nJgi1Ek0licPiyLZt4IN3wjgE=;
	b=djqHqKUiBkdWK3y9fNWjJFN5lheZ1iaIwOVS9W2/avNdZswTef9Qugq1EcZ57NmGV2o5
	 jg8suTKSBlO8XQVxr5JNaY0ZwN2QXz+Q31utbbZc2E8Pv+xmZOlJZTBBhKy8QhBpTx81A
	 BmmrNUrhayNCOB6j6xeiU6I5bvmVaIcW06bas84GqJzqIn9sDTyf8qgRnvjBhnVOilXne
	 OlPoxcV8W5uHonagvb1ulHElfA5oxBl1ElViZ2K46kXqm0huyhI4tdcdXFyX6oEpGn37F
	 FIlGMUvaC1JyUypu9aWJoNJUW08P2qKqaFGrKJEd23ChTLerls336DYmHszEjWQSnAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gk0RxMvZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08535606A68A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 14:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gk0RxMvZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1AD11F008B5;
	Mon, 21 Dec 2026 14:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864178;
	bh=OyEw+LN52pQk2SxgH7nJgi1Ek0licPiyLZt4IN3wjgE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gk0RxMvZ/ITSRhdrfbrLfI2spVVj2C47WgqldG2Y2cQgJ/UTZ32ie7SFg3sj1aaMW
	 75OufQGI4NmQQLKPJNnSw2Rr29JDb4yQVMFX0MUcb62xkek/XgBiahLfGxeJuT4AvK
	 D10fXOZ0O93GKnM/dzLEvpDGD8gHa50m485iYI1h4b4NfYZopzF9dxkE4KBTf8uevI
	 zbpQTeoWBK8+4F4AHHJFSTCe2Zhc3frTqpBUaUoxzJadMTok3BsHXoh/hFRmOQoJWz
	 bNZoh82RfB5u46kuWoXY8qA68cHGG8PL3foVEYsud8jbKsIcCVF5g3UnJd+KZHFcLj
	 RKGwWbQAvIiTw==
Message-ID: <sashiko-outbox-281820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/15] vfio: selftests: Add sPAPR TCE v2 IOMMU support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Narayana Murty N" <nnmlinux@linux.ibm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221143109.90438-6-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
 <20261221143109.90438-6-nnmlinux@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 14:42:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vfio: selftests: iommu_spapr_init() unlocks mutex before
  exit(KSFT_SKIP)
--

commit b094ce383ae7026a83cab5e0c835a0438ce84c68
Author: Narayana Murty N <nnmlinux@linux.ibm.com>

vfio: selftests: Add sPAPR TCE v2 IOMMU support

This commit adds the sPAPR TCE v2 IOMMU mode for legacy VFIO containers,
querying the default DMA window and dynamic DMA window capabilities in
iommu_spapr.c with inline stubs for non-powerpc64 architectures.

> diff --git a/tools/testing/selftests/vfio/lib/iommu_spapr.c b/tools/testi=
ng/selftests/vfio/lib/iommu_spapr.c
> new file mode 100644
> index 0000000000000..67b5d1f58f439
> --- /dev/null
> +++ b/tools/testing/selftests/vfio/lib/iommu_spapr.c

[ ... ]

> +void iommu_spapr_init(struct iommu *iommu)
> +{
> +	static pthread_mutex_t lock =3D PTHREAD_MUTEX_INITIALIZER;
> +	struct iommu_spapr *spapr =3D &iommu->spapr;
> +	int ret;
> +
> +	if (!iommu_is_spapr(iommu))
> +		return;
> +
> +	/* Several threads may set up devices that share one IOMMU. */
> +	pthread_mutex_lock(&lock);
> +
> +	if (!spapr->initialized) {
> +		ret =3D vfio_iommu_spapr_tce_get_default(iommu, &spapr->default_window=
);
> +		VFIO_ASSERT_EQ(ret, 0, "VFIO_IOMMU_SPAPR_TCE_GET_INFO failed\n");
> +		if (!spapr->default_window.valid) {
> +			fprintf(stderr,
> +				"Platform reports an empty default DMA window, skipping test.\n");
> +			pthread_mutex_unlock(&lock);
> +			exit(KSFT_SKIP);
> +		}

[Severity: Low]
Can unlocking lock before exit(KSFT_SKIP) allow concurrent exit() calls?

When multiple threads share one struct iommu (as in
vfio_pci_device_init_perf_test), unlocking lock while spapr->initialized
is still false wakes waiting threads into the same branch.

A waiting thread then repeats vfio_iommu_spapr_tce_get_default(), logs a
duplicate skip message, and calls exit(KSFT_SKIP) concurrently during
process teardown, which is undefined behavior and can crash or fail a
clean skip.

Keeping lock held across exit(KSFT_SKIP), as VFIO_ASSERT_EQ() already
does above, keeps sibling threads blocked until process termination.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221143109.9043=
8-1-nnmlinux@linux.ibm.com?part=3D5
