Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733405;
	b=X30M8ASUn06Q+Gvm4Zw7ZkOLelBLGvUUr09MjSr74U6LtK4BU7hnJhHwQGe3hYuuuiD1
	 HvuapiedhcMc3VWh0Xhf8jOwKV+XGeb9683NlnHgxNHHo3fQ1/LUd6Fkv+CDDute2MxpZ
	 xU4r7RLd3nMGzSeebCOoR4OudKQCDTidb+R0hE1IqpG+GC+5JB8xlqydPe4oNnhksUyty
	 YEOMlK7tj8zMTLDV30pYC+AGfWp5uv5ODnb6iD88cGGc5S/+qUGEk8pUdn+G8pJEVAkkB
	 Me5S2Rm+OH+MV3K1zAIkFB1kiKmf4mmJjxWZJIbCBD4BHgj7Ozzh7V/RuYy8R/rVz6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733405;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cKag641L2Fv3KfHNE24TUGPafJVWE4iKlXghO/lcZZ4=;
	b=iPfA5NEde7QEHWW2s6RzmZJm+UOTXbHOwf4ZVQ7jJc/v/kqeKK1iX9uXJUc3GqSp5+qE
	 ALLBsffDB5KF2UY48in/reO75qZR1o9mj85tI6av9/VuKsddJDwolA68/JjyHXZ+49sfh
	 JSRxnhSpwqKM2XO44AqX0mJnfD3cgE0VgcfSnt4sSvDYoRY3XLhEGL8wh+5BNM160yFI5
	 Cn+EfRLu0FJLmIishR4EpOpepGS6o7nUak8kSbXPfmDKBMHZ4UAFNO1v/upM6yO2Hh2Qq
	 NNbrjFi2K8UrbIBDlgqsNeztaeENjyoV7IAAYn4hOW/lMXiwOuMoBvirUG8zCbrzPzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEM40AUm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40715606A330;
	Tue,  8 Dec 2026 12:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEM40AUm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DACC31F0092B;
	Tue,  8 Dec 2026 12:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733404;
	bh=cKag641L2Fv3KfHNE24TUGPafJVWE4iKlXghO/lcZZ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mEM40AUmXy3rt2HIIrWimp6XTLt+dEiaR9RQusbBv6ClBVcW7I4YSSpXyzdECt6fm
	 9l1gzFXuX763ejbpr6l0fl6DLGuawNL1NvRQMOCcyD3v4zAA30AWcJUp4CEcIXjx7/
	 M7K4AWGilQUn7ya0erQrMGyQfRWGqLbhepOy1BQ+al+KuCeGePGyXVWa8bONxgqmsR
	 DfUgabvI+qhjPxvzAGELpyd8KlQRMAaBMz2xsVdtRAcyFyKicm23wFuHyY4lVnb8B2
	 Je1MJQOJj8rFxTiLJ+SMK0j56AUbpbCMnwllHqEvojOtULVFmWsSMAEjeTGms7VImm
	 TpBUEKJjLYMuA==
Date: Tue, 8 Dec 2026 12:36:39 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Ritesh Harjani <ritesh.list@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure
 guests
Message-ID: <axf5yInkmI6oQUt4@gremlin>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>
 <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com>
 <aw7bdETexi6sYIdb@gremlin>
 <ld60uv4f.ritesh.list@gmail.com>
 <axfylkW0wUOBPu0C@gremlin>
 <jylkufnl.ritesh.list@gmail.com>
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
In-Reply-To: <jylkufnl.ritesh.list@gmail.com>

On Tue, Dec 08, 2026 at 05:51:18PM +0530, Ritesh Harjani wrote:
> I think this Patch-2/2 will cause merge conflicts with this change of yours [1].
> Since both are making changes in the same file to the same function.
>
> Since your patch will go via MM tree and this via PPC tree, so I thought
> maybe I can wait for your patch to land in Linus's tree first.
>
> [1]: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/arch/powerpc?id=73ddf791f24945b66114d520a33935548524d111

Ack, OK seems reasonable.

--
Cheers, Lorenzo
