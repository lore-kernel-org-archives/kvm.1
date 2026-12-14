Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270176;
	b=lHqcZeYPJxM0ICxi+I2HgzMt43hMKri5QzYGovK6R8q9Gx5Vll/TbMLAWhTAcSlVy4aS
	 ZvClYtTAM7iLazc+6JdRKZtYmDpwOZLHIX03G6uFBiXOgR8I3C3aW6z17x+gGs7h5hU3J
	 woFJVGzlbNPPR9VYc2eGPgQGYMna1b1IbzbIfKp77UqDEnEhGfucPD9zRBeAHPTZdZA50
	 X0/NV3vid6VuUjEU6VP2VneIeo44S/kVzgQ+Z2CoeUOoKixMAYCbQq72Ry6FOzKpHQrqo
	 mzJbVM8kvirCZzTu76sox95YfMW3IjMnpY3ynsXefNrTqHdQ6jtVnxh2XfYsUFI3YoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270176;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PGXf5uGWRjmXO6Yiwz4sf6iJYp3Dv/vgjBKhHa4NT+A=;
	b=4bAKsavHXmWju/IqYA9kwQrLvHk50z9R6X4JAFAIP/9oNK7yZUt9SSBB4Z2SO/Zds4nD
	 vofq9Ww88/YWAzGfqn+xUf53NnIp/uzZTb1AhHxsFBl3jfr2RWemcxh0Wt0GHPWJFLZsV
	 hOYUb44DVBIvhNWFJU0MQVbW9CNTU0V7BeN9hoPhFLdycTqNXO7a5J3Wc3E0UIUe3ywhR
	 ujEouHGMqinG97jUgW10FQKfCc8313Q3Z/wlZRZLzuNqeeWkY/4Le9ABh9I3ub/tkcLlw
	 Ga2Gx78CSo7rCNAk1DfYxSfXw+Hyltf0rkrOk9cRHI1l6/x1k0DRFP2V3hBnPHhaxQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwP8GYvM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D317606A31D;
	Mon, 14 Dec 2026 17:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwP8GYvM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66931F01566;
	Mon, 14 Dec 2026 17:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270176;
	bh=PGXf5uGWRjmXO6Yiwz4sf6iJYp3Dv/vgjBKhHa4NT+A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OwP8GYvMHN83U2lYvHt+uyH95WUucrZx848C04hVmqwhZXRhDKEsHYBOZv5QXIYfs
	 h5/C49Aw1wo++N4G+Yl8JWc8qgEcyEV3Vk4fmvxdlipvyAJsYdj/7UL02JJ2DVHgo4
	 u1b66nJGfz6wwoOHkejncQYyCXsDH97lx1P/CJCwFbEHCIER21KrGNvIcBbk7NXkHI
	 9bfa8WFbwb2GXk74evWShHC7BZiInBNVdlePMgpk1CT1+DmbSicgC2TS1n2nl0QrTO
	 hJ+8r1w4ev5T+1+TEX246+DnPxw5vvN2470uc66G57WatGiygqnytgvcBI4bIAwk+S
	 S7FRJ/qUgL1Yg==
Date: Mon, 14 Dec 2026 11:42:50 -0600
From: "Serge Hallyn (AMD)" <sergeh@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Kim Phillips <kim.phillips@amd.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Nikunj A Dadhania <nikunj@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Michael Roth <michael.roth@amd.com>,
	Borislav Petkov <borislav.petkov@amd.com>,
	Borislav Petkov <bp@alien8.de>, Naveen Rao <naveen.rao@amd.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, tglx@kernel.org,
	mingo@redhat.com, ardb@kernel.org, hpa@zytor.com,
	linux-kernel@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org,
	Nathan Fontenot <nathan.fontenot@amd.com>
Subject: Re: [PATCH v2 2/3] x86/sev: Report distinct termination reasons in
 do_vc_no_ghcb()
Message-ID: <ayAqmkJe1EQzM2Va@shallyn-amd>
References: <20261211184243.149740-1-kim.phillips@amd.com>
 <20261211184243.149740-3-kim.phillips@amd.com>
 <e8e7b827-5a8c-4f87-a119-2a10b1e0afe2@intel.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e8e7b827-5a8c-4f87-a119-2a10b1e0afe2@intel.com>

On Mon, Dec 14, 2026 at 08:45:49AM -0800, Dave Hansen wrote:
> On 12/11/26 10:42, Kim Phillips wrote:
> > +fail_cpuid:
> > +	/* Terminate the guest, blaming the CPUID handling */
> > +	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_CPUID);
> > +
> >  fail:
> >  	/* Terminate the guest */
> >  	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_VC_FAIL);
> 
> This is quite creative. Neither of these return.

Heh, yes, I had to verify that...

> Could you please restructure the code to have *one* end point like this?

I was thinking that it might be more confusing setting a
variable with the exit code, but thinking again, maybe not.
