Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147369;
	b=mSWwul/razBxNVH5FIUJgnSUsZDwdiQqX2hGMOE4aGaNi4LFf9tlmIejMpfHrm2gxn0q
	 11vukhg755o55mbSYXlE/v9JGr6wzTfo/O+UZT6KzR+/p9CEWwTVDN185MQWRCQg9CGzK
	 r4c4Sdc3N7Vq8w/ZJvcp0ElBPCWiGYz8BRjb0L8dJPvJ5IYVMw4GQeW1pABelS822mQQj
	 OijRGlevJyZGCKlA9Kky/dCVCOd4/lmaBQv55Vhpn13vQVx94xiOR4s61Ua9iIQQ2Y4VJ
	 Zgo5qsPSw4hEm5RiwT9MVxw2FI86zPzmERArw24aQ3iFsOtp5nxavMaQ4HlejW2FYsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147369;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RUTOu9g6cx+f5t97lWtRmRYuz/lV33ekzVsF8UQFdsY=;
	b=MJzhIUBTYQxBAt3oe2al+r45b4eGXVJmdBYydUAVsOVw3KKZM4Je4xJ/cB0cwTCW1ZSh
	 kYl87z7dVgGYDo+zO4o7wy5Wh7NB7bjICMN5OKfnOc3nk0Q3ymgmmYrTGyMGid1ECB4zj
	 Wk4UEKRZTsvS7NxJ/BMG04loKxzX0TzrdZExJQorRpFxBA0kuaIaanF8i3PbTDym+g6gT
	 4aUMtWwZTNL1UtNULm+hjWjq7Zy2DUWz0TzOoDNOUyBCH16cTH7+8tmLXbynCZ3mCopEP
	 v2O/gVmFz382cJ3STUiGjqU5oY8uDToEnVQ7Ln5PhUf71ZBUiE3egyc/NevybqBxmkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ys90zwBB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E45606A32C
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 17:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ys90zwBB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7A01F0092B;
	Tue,  1 Dec 2026 17:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147369;
	bh=RUTOu9g6cx+f5t97lWtRmRYuz/lV33ekzVsF8UQFdsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ys90zwBBFy67wefLb22rzOLVBmERn7HOj04UR0lTlf9R97c/cbo7s6jrxHr4G2mO0
	 KmLMiP6tQv+rR3KWMcJ6g+CzAn0ooiOs4lJkaDOX7oN07hQffNBml9Qw+/MU+zweL2
	 C3wHGF89MhZrnO3LZY27l4NJ4/4U2onvDucRQfjWgzRWuMDsJuGHuuytHILik/FFwc
	 HAu43AizWUsuPRPfZsweUBx7gOvT/Q6xJLCWIKZRwb5rKLTndYDllEL7dIAi67GpnJ
	 pLfY+HtnMMyNE0HBJqvDOKIo7t0Ky+h2BKyFyhghKTW/VUq5k0B0+ctNTHcqu7XLcR
	 csIUXSD4VltPQ==
Message-ID: <sashiko-outbox-243896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct
 map 1G page support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yeoreum Yun" <yeoreum.yun@arm.com>, "Russell King" <linux@armlinux.org.uk>, "Huacai
 Chen" <chenhuacai@kernel.org>, "WANG Xuerui" <kernel@xen0n.name>, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "David
 Hildenbrand" <david@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Tianrui Zhao" <zhaotianrui@loongson.cn>, "Bibo
 Mao" <maobibo@loongson.cn>, "Anup Patel" <anup@brainfault.org>, "Atish
 Patra" <atish.patra@linux.dev>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Andy
 Lutomirski" <luto@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Jonas Bonn" <jonas@southpole.se>, "Stefan
 Kristiansson" <stefan.kristiansson@saunalahti.fi>, "Stafford Horne" <shorne@gmail.com>
Cc: linux-mm@kvack.org, kvm@vger.kernel.org, "Sohil Mehta" <sohil.mehta@intel.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:49:26 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] x86/mm: broken >1G fallback in populate_pud() with
  direct_gbpages_enabled()
--

commit e848aa5278a55a110f7b37832d4d11e02e068633
Author: Dave Hansen <dave.hansen@linux.intel.com>

x86/mm: Introduce helper for checking direct map 1G page support

This commit introduces direct_gbpages_enabled() to check
CONFIG_X86_DIRECT_GBPAGES, X86_FEATURE_GBPAGES, and direct_gbpages, and
replaces existing direct_gbpages and feature checks with the new helper.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@=
kernel.org/
Link: [2] https://lore.kernel.org/all/20260902-dummy_ptxp3-v3-15-5d8f5b17c2=
5c@arm.com/

> diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
> index b1d5c5a0ffb41..f27811e6e00bd 100644
> --- a/arch/x86/mm/pat/set_memory.c
> +++ b/arch/x86/mm/pat/set_memory.c

[ ... ]

> @@ -1737,7 +1737,7 @@ static int populate_pud(struct cpa_data *cpa, unsig=
ned long start, p4d_t *p4d,
>  	/*
>  	 * Map everything starting from the Gb boundary, possibly with 1G pages
>  	 */
> -	while (boot_cpu_has(X86_FEATURE_GBPAGES) && end - start >=3D PUD_SIZE) {
> +	while (direct_gbpages_enabled() && end - start >=3D PUD_SIZE) {
>  		set_pud(pud, pud_mkhuge(pfn_pud(cpa->pfn,
>  				   canon_pgprot(pud_pgprot))));
> =20

[Severity: High]
Can this corrupt page tables in populate_pud() when direct_gbpages is 0
(for example with nogbpages or debug_pagealloc=3Don) and a mapping spans
more than PUD_SIZE past a 1G boundary, such as when
kernel_map_pages_in_pgd() populates efi_mm.pgd?

When direct_gbpages_enabled() returns false, the 1G loop is skipped while
end - start >=3D PUD_SIZE.  The trailing leftover block then resolves only a
single pud_t entry and passes the entire remaining range to
populate_pmd():

arch/x86/mm/pat/set_memory.c:populate_pud() {
	...
	/* Map trailing leftover */
	if (start < end) {
		long tmp;

		pud =3D pud_offset(p4d, start);
		if (pud_none(*pud))
			if (alloc_pmd_page(pud))
				return -1;

		tmp =3D populate_pmd(cpa, start, end, cpa->numpages - cur_pages,
				   pud, pgprot);
	...
}

Because populate_pmd() never advances pud across PUD_SIZE boundaries,
pmd_offset(pud, start) wraps pmd_index(start) modulo PTRS_PER_PMD within
the first PUD's PMD page, overwriting earlier PMD entries and leaving
subsequent PUD entries unmapped.  If the wrapped range also has a sub-2M
tail, pmd_none(*pmd) sees the 2M leaf PMD installed earlier in that same
PMD table and populate_pte() writes 4K PTEs directly into the mapped
physical data page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-dummy_ptxp=
3-v4-0-9dec1da6a49a@arm.com?part=3D12
