Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590122;
	b=qJQT6+juKPs5jEv/9Xx8XV706gisJTJmYvkB7OyPliNKXEa17NtzGGpo8cCPUSAw9aK4
	 7zChcGML6/8ttoCm1HvJ5/K5SYTZEM4I6XO79CgaICMkGizJI2NRp+/pNHY/l9Jrgosh2
	 t1CSO1pJVSPva4W77wUc1800i0u1yl+DExnbCMx+gq4wELNUwxq8aq4SeABk6dt0JP+9f
	 ryIHA1C1o18TitoE8n3Ugi0KmOS+64dmLzg/wo9ki84KaHSHtgFhO/6p/S3FTz7rFoWUk
	 RzodZ1tOPqhTR4R6CyiSO5XxY9EvtJDRv2iix0GJh6tM6bVWg+kHqg8mad4ZO9hDcmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590122;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=idk+bIyfLnULZiLUPXCuJaS4BsIE3dW8BAdLr5E1dK8=;
	b=b1UT9bUevrayFMwP+bOktZ1QfVj2Jv87kPwGUpiQnQQBkZdbx2j0F38FY/CjXVykARQ8
	 JfWH8UWbDToCgvyyjLUXJbUxjg9RJ9OSbW4sZaju2zUsyDtKHTHL01vPH/3W1dEfUNBpy
	 fp0d9+4KUlaVVlECNmpokpzMjdfzKYWA166y05nYSxDIrEmB3Qi/Nrjl7gNp1/NIR6AYg
	 3l7UyNUEbV6Yg3Z2mmBe/MBhx90JxnMbo8T334gzdfMBDZxCq2uz2H27bTakRiQYaAehA
	 gZsMfX8jWAFLi8no4igKKwj8MdVrj0Q3CCv/LiuPJ4MaRbGC0sN3HCAlQ4p6ipcQ6ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d32UG0Qq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1C1606A31F
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 00:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d32UG0Qq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47FF21F000D9;
	Wed, 30 Dec 2026 00:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798590122;
	bh=idk+bIyfLnULZiLUPXCuJaS4BsIE3dW8BAdLr5E1dK8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d32UG0QqxG4sJVHuakKrXlydPeEbqmjNpMz6TtGtKqydTRhyjUqZkI9dZasbFjwCS
	 CrxHg2GCG8D5KklUA6bu3V6Jt2yoSWOZFhglcgjeKo3XSeCuJT1etfLJB9/3ut9QRD
	 8+lgpCrJyb/i9LGyiJeaCsoSpWUOvcwsDVCTBk9h1+druEuBzxtY3Sbvo24xA0hRBS
	 6EkFO8jKLtzNdPEiLH8AZ45ZmDi/7zlfS0L6lvUQMzIgFGeuI68SWcRyy/KRF7zIFY
	 C6izz8ht6XMUkQvdTKJzq9PiCUkohMRcuLQP+Uy3UBQdh7y9BgY25zwWaJv89/8yBM
	 2alRKg9ZLcEng==
Message-ID: <sashiko-outbox-292192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KVM: nVMX: Expire a VMX-preemption timer whose
 deadline has passed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eva Kurchatova" <eva.kurchatova@virtuozzo.com>, x86@kernel.org
Cc: kvm@vger.kernel.org
In-Reply-To: <20261230001043.484219-2-eva.kurchatova@virtuozzo.com>
References: <20261230001043.484219-1-eva.kurchatova@virtuozzo.com>
 <20261230001043.484219-2-eva.kurchatova@virtuozzo.com>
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
Date: Wed, 30 Dec 2026 00:22:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: nVMX: missing mandatory Signed-off-by trailer in commit
  message
--

commit 02c211fd4ab191925a841fdb62779f9267ee5f3a
Author: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

> KVM: nVMX: Expire a VMX-preemption timer whose deadline has passed
>
> Return '0' from vmx_calc_preemption_timer_value() if L1's TSC is already
> past the deadline of the emulated VMX-preemption timer, so that the timer
> expires before L2 runs, instead of returning a wrapped timeout. Commit
> 850448f35aaf ("KVM: nVMX: Fix VMX preemption timer migration") added the
> function with this check, and commit 8d7fbf01f9af ("KVM: selftests: VMX
> preemption timer migration test") dropped it.
>
> The deadline is kept across a nested VM-Enter that is not a VMLAUNCH or
> VMRESUME by L1: on RSM back to L2, and when KVM_SET_NESTED_STATE restores
> it. If L1's TSC has passed the deadline by then, e.g. because the timer
> ran out while the vCPU was in SMM, the subtraction wraps and
> vmx_start_preemption_timer() arms the hrtimer with a bogus timeout of up
> to an hour or more instead of forcing a VM-Exit to L1 at once.
>
> Fixes: 8d7fbf01f9af ("KVM: selftests: VMX preemption timer migration test=
")
> Cc: stable@vger.kernel.org

[Severity: High]
This commit is missing a Signed-off-by: trailer, which is required for
acceptance into the kernel tree to certify the Developer Certificate of
Origin.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230001043.4842=
19-1-eva.kurchatova@virtuozzo.com?part=3D1
