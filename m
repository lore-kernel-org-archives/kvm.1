Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507193;
	b=wqvJ53SE28r73Mib0ce2/SxqnPNbYjnfXl2TOWbpGLMeKJhCRwAWWwVsUICrorOPevGk
	 bTBsjmAycLfIM0Jo2SkgI7/Xsad2ahCL3sW2ntS0d6nLuTUz1MyI/c9LS+cqY0pZty18V
	 CvxemURdCBPyCkNZdcRV6Zi8pk8S01YYvT/A8SrCh7pN7txAhfybkU422mA4njL1weZXW
	 myCA3wx5QQjNHQdYkn064vJ5Ci2xItum3WW9BiudIACUNypDFGuJlQjihNsLNhE/hzCBO
	 IC9jSkBuHcQrhln8Y2q4S928vWD36+DoMSb/yjCfzRHHvp24KJrzzRhF6j+YFWvr5pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507193;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ASVTeKP4H0XWyn+hV/HGxdXuqRGLnqB8Hrz4uKJV8iQ=;
	b=5XxpdVDQ3o29RLPQo6RQMgXCSUTGx7ZTYnl1F1bgBJj1Y2MSFHitugobR14+IFyM1Leb
	 f2CX9m7hzRhljn8BINNNmzkJLmbsspyeVHhr2t9CN5kRWrrEkTYWPeYvaNgENY3g1KkmI
	 Rb4xwtRNfOeM4hywfBTkhpQx5SzY1n/tgrEcbPBlMIWqRWr5Jp4uHf7s1m00AFjhQkGsP
	 skJRdmKU9PU9Hkk/dWqPOObanTVCDsj3EJ9p6KkSzOIRunKJrO5dCoynfEUN9UnF4mmYT
	 7JoRjCYWaC1BSIYZfNTd9+EasGMD49DKjhtHFiKdBH2LZDOUIj38O7rPMBGp9+7NwEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7NGKDdK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA69606A31F
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 21:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7NGKDdK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6F71F00936;
	Sat,  5 Dec 2026 21:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507193;
	bh=ASVTeKP4H0XWyn+hV/HGxdXuqRGLnqB8Hrz4uKJV8iQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c7NGKDdKfif8q4ZYsTOcRaNwaJAENshTFX0KgMBd9us+dXpVaH4YenyEYZ6BuwEDb
	 HClM/6d6JbBBomxV/N8uKDcNTRYYRCpoN6dMFZyNkbCgSVwQlTDRPt06WP2/Tc7qU2
	 hx3589hyOdNWL63neAjl6Z0OCkbr6k9wZesJE2NjUO591nZSNTEdwBT1Qa6hwSbq4u
	 SXb8bxMXmySaylwxUDgcTIOVbcP8Yc3yERtXQzS9uDMHKHYs4QAkdT45hhSxqofSMy
	 nK3SHxLRRIGxGrtX9hWqMMp31MH1i8JV972QLandbhAbET2ItwHsAiUTiGHJic4+yJ
	 styyvT1ueiDTw==
Date: Sat, 5 Dec 2026 22:46:27 +0100
From: Thorsten Blum <blum@kernel.org>
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: maddy@linux.ibm.com, npiggin@gmail.com, mpe@ellerman.id.au,
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
	hollisb@us.ibm.com, avi@redhat.com, yu.liu@freescale.com,
	kvm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] KVM: PPC: Fix a memory leak in kvmppc_e500_init()
Message-ID: <axSGM77Bxfcp47eV@kernel.org>
References: <20261202091701.9062-1-haoxiang_li2024@163.com>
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
In-Reply-To: <20261202091701.9062-1-haoxiang_li2024@163.com>

On Wed, Dec 02, 2026 at 05:17:01PM +0800, Haoxiang Li wrote:
> kvmppc_booke_init() allocates pages for the Book E exception
> handlers. If the kvm_init() call fails, kvmppc_e500_init()
> returns without freeing those pages. Free the pages on this
> error path.
> 
> Fixes: bc8080cbcc88 ("KVM: ppc: E500 core-specific code")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---

Reviewed-by: Thorsten Blum <blum@kernel.org>
