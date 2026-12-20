Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778685;
	b=KNxbchAZB5vFhymvZo7RGE2rmaozG7zsU4tkYYXgluQ3ZbqwF7pOjb8lcEpXuSK3Swgs
	 XbVPN16DEtai4Aim7Bx2ZWa3TdkBKgPu4l2qy6rv5iJ6QtMbD1j5qPO92Y1dQux+Nog2t
	 IuCUzojeBQzY2hkvU8IngPqwWr1uVXZwJu75K90a8l4QoCZ46HlasDKxeRvUOLrltsWT5
	 l6/Auv26mZBH+ehLKBDzBnZ3mN/r/AQr9cFFbkrXzQUjVosJmTPcER7OjeF7KzXCpHv6f
	 jF5K8eLXSqdXA7wAL6yOSl6Pk7MuXe2m0qUJZlYtyJz8093k0SKtQJxv+FesGdrwmQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M6bxs7cZ16IRXuOo7W1avJuGr0PuMpb0CLiucqQGagE=;
	b=XzKMUAZ2SD3Y9+FnMk9uJxKw10kttR444TMtq/Z+M5s5cshlFhFDvZHDwSjbHMADRWGr
	 /59JYmLeAC9T++wHDXi1wjIshhUkrhM80Sord12mQYnioT38JQ50Qggskl6UwyL127Pa5
	 YNaEpvG6oSo7DljR4i6lBbSomlNxxz9Rskwt0cZvwgwd9xZmT3NEj6OJs6CNv1SQ66roy
	 kGvpounl7rpOAU0MTnC0GVFSz97fPz44sj78dNx38/d6byMqnMeOr8zhpYXni7w3Q04C1
	 LeR/wtBgYgR5+w2PINlh5CwRlZDCzsXV5fN2vZeYLRhxQuPZpC1tLFPcPuGdMS8gGKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMi+ipUV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CA7606A31A
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 14:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMi+ipUV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF3F51F000D9;
	Sun, 20 Dec 2026 14:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778684;
	bh=M6bxs7cZ16IRXuOo7W1avJuGr0PuMpb0CLiucqQGagE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hMi+ipUVHGP1i+LW5CszTcD9L+ESbdFh7hdmcNeNL3wwTTHky+r0kxIMplf17Ew0K
	 04eCyuiJ7xLQ+0NFY3WL9watbR/Z1uyWYgaJfoX3BtJVF4ZrruAX5YLZpVmBFbG0q5
	 7x6ohJtXMargiQN5rR9j4r2DZ3FzUPT+UJnniCYt8dnj5G+YMRa++L7WnhKsDVXmyV
	 ltTaOvAVqaLAq9B/LB2/L4/QegTnL9xqqkYCc8wOdq1R2S6C6M3miKDLZ1iJpo2fgS
	 7c+hS02FDNMoaftaZDFGcS7nl1nzxj8yHKDIZ6QjCUjIQA9dzjrruepe14HXGLzP7X
	 3S66pII+Qxwow==
Message-ID: <sashiko-outbox-280459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 5/7] RISC-V: KVM: Support migration of raw SBI PMU
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: fangyu.yu@linux.alibaba.com
Cc: kvm@vger.kernel.org
In-Reply-To: <20261220144634.46306-6-fangyu.yu@linux.alibaba.com>
References: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
 <20261220144634.46306-6-fangyu.yu@linux.alibaba.com>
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
Date: Sun, 20 Dec 2026 14:58:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kvm: riscv: ctr_cfg_match() accepts raw PMU bindings rejected
  by migration
--

commit 0b79e76d311a43cfe064357538740fd34623772e
Author: Fangyu Yu <fangyu.yu@linux.alibaba.com>

RISC-V: KVM: Support migration of raw SBI PMU events

This commit extends RISC-V SBI PMU ONE_REG save and restore to support
both SBI raw event types, masking exported selectors to the bits passed
to perf and updating the KVM API documentation.

> diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
> index 7091493f8ba77..f0fe2c7cb85f5 100644
> --- a/arch/riscv/kvm/vcpu_pmu.c
> +++ b/arch/riscv/kvm/vcpu_pmu.c

[ ... ]

> @@ -402,6 +414,9 @@ static bool pmu_migratable_event(unsigned int idx, u6=
4 event)
>  		    kvm_pmu_get_perf_event_config(event, 0) =3D=3D U64_MAX)
>  			return false;
>  		break;
> +	case SBI_PMU_EVENT_TYPE_RAW:
> +	case SBI_PMU_EVENT_TYPE_RAW_V2:
> +		return idx >=3D 3 && !get_event_code(event);
>  	default:
>  		return false;
>  	}

[Severity: Medium]
Can kvm_riscv_vcpu_pmu_ctr_cfg_match() bind a raw event that
pmu_migratable_event() later rejects?

kvm_pmu_get_perf_event_config() ignores the event code and upper bits of
eidx for raw event types, and kvm_riscv_vcpu_pmu_ctr_cfg_match() stores
the unvalidated eidx in pmc->event_idx without checking fixed-counter
compatibility on SBI_PMU_CFG_FLAG_SKIP_MATCH.

If a guest configures a raw event with a nonzero event code,
KVM_GET_ONE_REG on GLOBAL or COUNTER fails with -EOPNOTSUPP, blocking
migration and contradicting api.rst, which only mentions firmware bindings
causing GLOBAL reads to fail.

Should kvm_riscv_vcpu_pmu_ctr_cfg_match() reject non-canonical raw
bindings at configuration time, or should api.rst document that they also
fail with EOPNOTSUPP?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220144634.4630=
6-1-fangyu.yu@linux.alibaba.com?part=3D5
