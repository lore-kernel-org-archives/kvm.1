Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135723;
	b=JMrfjEurnpueux3rOfexzMqhOa9XhoIMHRmRAIwF+mGeZB/cnxPV8Y7eHXwRjusIAh+Y
	 MyqNcvJqwBvsACPs6KNHYTiddw7Nrgzan/GKkMG6BBTHPiza5P9xtRszs5KPOfkxOWo9D
	 v7Eq1r6hg70yvGJ5kYkDSthvO1y1qxNd+bpLmDxr8rWMdA8334ZBQwG8PVjcvzj2vFuWu
	 h+CqFy0EmpOKTI2moQN9GIxvBRcUTcjJ5BJsuJlR2url8hZiOMkoTZQHISU0agPznGm/O
	 KZYZKpGsN438tYof7ROplp+O6AkOiwSybv/QaGEB4f712Edo6GVhM6BAimfHpb6e82g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135723;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zaCVC12xhDwUX3BTHHy6ZX3XsmSshMITArvO73aekus=;
	b=DgCBS5C6iD2K63Ln9OXJPcx/bKmp992nKF3xtAUe/804ANmXqC+THHuRS1eCLdyWp/pu
	 e1VweSLmEC5l862MZxra03Jo52uNi6x7N1j3ngqNyuqtMZ8jIpXsfls4EwR7sIXMsfdrS
	 VA2uRB1C+XCCaG+tCSbigKYi8+e7b+7xE4KpNWOSuqz07M82DoTDakn3OweYfdXYUZjEl
	 z4uFR6hpRFiZggn02luzUa6IuSFWtBh+LXsmCje1fds98oigul41kClR1QAQ3yZStWefk
	 8T/hJWSXPxZt+Uz9aFSXmK2HHMk3xAlTkAMnZwp7Znety+aZeAOWoTl4ij1K1mrME4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HKoH/pee";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25D9606A31A;
	Tue,  1 Dec 2026 14:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKoH/pee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 485301F00897;
	Tue,  1 Dec 2026 14:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135723;
	bh=zaCVC12xhDwUX3BTHHy6ZX3XsmSshMITArvO73aekus=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HKoH/peeTSCG8LjcTs1ywBIOsAP6iNihijSz6/UrC7i4Epafnv/SAbm3COPAvjxO0
	 7ZR8755PILm7IBXOVp4z81Iz8S0T43KnXWGOfhYim3PrtSFWhT7aK4nW8tNDhMT1q1
	 uJF4sZEokcThzeT1ynC3s8ocyiGhsDf9RzFf+zgtIdyoOBm9PyNVOXnsITBHZHzHWp
	 FkkVjITGPdfsmApQfq/YRvZ7b7Yi5g8GdQvyZa/2dypqd07JzFdUIRFocbKzZX1nl6
	 12fa3Uajf/1Rj/iwMfUP/VDwsi1kFi9Y3tPRfSosCE1VHAB+YmD1+h4AiWNsBD0llV
	 FveT5mk4s0kog==
Date: Tue, 1 Dec 2026 14:35:17 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 1/2] KVM: PPC: BOOK4S HV: Fix memslot rollback in
 H_SVM_INIT_START
Message-ID: <aw7bEDUZw7gdRUbc@gremlin>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>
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
In-Reply-To: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>

On Fri, Nov 13, 2026 at 08:21:13AM +0530, Ritesh Harjani (IBM) wrote:
> If registering a memslot with the ultravisor fails,
> kvmppc_h_svm_init_start() is supposed to undo the memslots it has
> already registered. The loop walks them with "m", however it wrongly
> passes "memslot" instead (which failed to get registered).
>
> Fix the loop by passing "m" instead, the memslot which was registered
> successfully, for rollback from the beginning.
>
> Fixes: 2027a24a75ce ("KVM: PPC: Book3S HV: Disable page merging in H_SVM_INIT_START")
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

You need some PPC guys to take a look but FWIW looks OK to me so:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  arch/powerpc/kvm/book3s_hv_uvmem.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/powerpc/kvm/book3s_hv_uvmem.c b/arch/powerpc/kvm/book3s_hv_uvmem.c
> index 463aef870c4e..190f64d992d8 100644
> --- a/arch/powerpc/kvm/book3s_hv_uvmem.c
> +++ b/arch/powerpc/kvm/book3s_hv_uvmem.c
> @@ -497,7 +497,7 @@ unsigned long kvmppc_h_svm_init_start(struct kvm *kvm)
>  		kvm_for_each_memslot(m, bkt, slots) {
>  			if (m == memslot)
>  				break;
> -			__kvmppc_uvmem_memslot_delete(kvm, memslot);
> +			__kvmppc_uvmem_memslot_delete(kvm, m);
>  		}
>  	}
>
> --
> 2.39.5
>

--
Cheers, Lorenzo
