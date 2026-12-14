Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246272;
	b=fIWUszHI2t1MaCBwu3J/60x+t8EB7zOZMxoNqnWrt/HAvDiM5z+LVoKYt3oZXT2Q2f1u
	 uf0wxKittycY4/p0iaNc9iOslsxyEsyB0UTFF8n3uqntDyjmVq/FbSJ2iMFJZUzmCc7q8
	 YZiPKIlzCguBzkuq5c55dmn6g8SguCl8Rds5Zhf17NMufHyMbUflsKXFPHg3zAJz/PFLb
	 vTWi98kFNMHLK7F28ri3eZEtXj77+ODscxt40YRkiMsBFDREkpWuDhRtA8S1z+ohZSWZi
	 O9DL2/Dk9xvHIYh6RDYQhEM/BcIYRhU+oq3ChDmjLFpm6vMYH/REt3cYNnJIU125dww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246272;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4hFWRihvqx1nhSSHxlxZSPhe9vSz2o98bfU6AZqlokI=;
	b=XwIRmuz8aHgOD3PJUo4EvRENwQ/VAsFvSXl3Y6OigGCcIwtSyH+S9z46exugmrKiY4cW
	 x2dGNgMtwaDnCL1kGCZ1KY9RKkv0khixaFi9CfgZIav7GuXomMV210jvG5A5wzy92CN2q
	 KckHQSggjiWjhVnZnhVdt7p438s9uaAk1pnDP2UGSf6/NUnu9zEi43De1DIsAwNQHrvnT
	 9buSmBtQtDJdKscsOE2GxqZyIj4wMto7BYyfRurEXqAe/Q8gxCFHRi4TljWPPXByfH/8p
	 w+RunQoBcYWtowl3jIQYSOd3Fdoc56JE1/oL8F+EwBD4BlH6Sarjt+anQLxd9jiSz+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NxAQPaut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D281606A31D;
	Mon, 14 Dec 2026 11:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NxAQPaut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53C281F01563;
	Mon, 14 Dec 2026 11:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797246271;
	bh=4hFWRihvqx1nhSSHxlxZSPhe9vSz2o98bfU6AZqlokI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NxAQPaut2pMUvxBOnNPQMy9zoKBracOe1Jo2j0JGPOhockfSZyt3MMSJyMQ1bn9hT
	 Wb6P4OQdrakbrUgLMhI70Plb10IpWK6AbYBLXBwWW0FbSsxO2RbMIjt44dNfZxUBvR
	 FRIUulqdrfTFGq4zN5dETaRs6OhLoOvoATR+KDe0=
Date: Mon, 14 Dec 2026 11:57:32 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
Cc: stable@vger.kernel.org, sashal@kernel.org, seanjc@google.com,
	pbonzini@redhat.com, kvm@vger.kernel.org
Subject: Re: [PATCH 6.18.y 0/4] KVM: x86: Fix DR6.BLD regression in guests
Message-ID: <2026121401-plating-skittle-98f9@gregkh>
References: <20261123121427.2803358-1-baoli.zhang@linux.intel.com>
 <20261211005139.3938532-1-baoli.zhang@linux.intel.com>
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
In-Reply-To: <20261211005139.3938532-1-baoli.zhang@linux.intel.com>

On Fri, Dec 11, 2026 at 08:51:39AM +0800, Baoli Zhang wrote:
> Hi Greg, Sasha, Sean,
> 
> Gentle ping on this series. It still applies cleanly to v6.18.67, which
> has a58917a271cb (upstream 719a1d58bf43) but not the follow-up fixes
> from the same upstream series, so kvm-unit-tests x86/debug fails on
> hosts with Bus Lock Detect when the guest CPU model doesn't have it.
> 
> The same commit is also in 7.3.y, 6.12.y, 6.6.y, 6.1.y and 5.15.y, so
> those trees likely have the same regression.
> 
> Sean, could you ack these for stable? Or, if you'd prefer, reverting
> a58917a271cb in stable would also make the failures go away.

We need an ack from the kvm maintainer(s) before we can take stuff like
this.

thanks,

greg k-h
