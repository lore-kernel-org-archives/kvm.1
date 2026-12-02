Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204451;
	b=wImSpXmxcdmJkVfIjAAdiARsAz2mnMF767cRG8BIhoXUJXz5HD7xjW1i2343viyvSQhD
	 apMPOx0z4nSuwmLLGNq/WnIPAeaOcUtsqnMeQ2NjEw4rbegFjEQ9/ts7eO1DK3VgZPR5I
	 +6TZPGi5JkhjM1PgQLsrvJRYNqjMIvEz8gfImeIjYAlx/q1k9wFv5clCjgDac6c0wbWZ/
	 VaSTVbivzfI1jaxUMEyxIObqNvb+DYLpGD2E0iF534iNvGtDTNeAw9MJ850GGjFJimWk9
	 xpDEwczIzO+bafSDog+UtBKb7ggAVm1maQgVm5aVbAboyd6pa5/tcEHg06DYVOxj+iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204451;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hFKtklvO3gMEr2387brhn4HEprR5wTO3Dp/nHIKwPMg=;
	b=uZuSFzeEpO7hciT1Yg0fqzDwu1P3CjQRunQ7ll23oxeSkVHyULSQNstwBajwkF3nkCBr
	 oQXnBynepuEXsNXbtV3T9xxCG83bwqzXSNrESWhJNKJrZHmXZw5gwgOdlImoJdg0qIBUt
	 CBrR6M8K8GdunvXN74Qtw+KmFzHlbw86265Ix1KL2zsElTXJu2YXyXv14mzLbIMaU0hhO
	 kAa84ikrQrd4sFG9OXa/7OxckPpKjMuid4E52Y51y13KUJ4vt3PLfSRrGQ+ANIEB4gske
	 gwFJ4T7WWmXPRc4u18L2+jx5Y+yvRjRhiuKl7sqxDdZXZ+neg5/mzRAzgYnkX/tWZyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bzqrOtD+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E053606A323
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 09:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E053606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bzqrOtD+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9D2AB1570;
	Wed,  2 Dec 2026 01:40:46 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D1DF13F7D8;
	Wed,  2 Dec 2026 01:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796204449; bh=Z4uRti8b1aMM9xBK8RW6995u+jJnEuxwQCc83rXR8EU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bzqrOtD+wvn0TiuIm4PGl4wpHj373Pz5/WyebrvFjofymGEb5D53o+s5z7ZxbCwrf
	 j/JEe/afVJgmp7xV5gSmevFz3GqazxNOxHhw3Bazjai1XkEZY47yrr27EvaFKrpK7u
	 Yt/XYszmTU30Ay5+hXwPkvM0J+wWtXZ6DoVa12tU=
Date: Wed, 2 Dec 2026 09:40:40 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Yeoreum Yun <yeoreum.yun@arm.com>,
	Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>, linux-mm@kvack.org,
	kvm@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
Subject: Re: [PATCH v4 01/20] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
Message-ID: <aw_nmLwQQlnuKVWr@e129823.arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-1-9dec1da6a49a@arm.com>
 <sashiko-outbox-243885@kernel.org>
 <fb2de06f-67d5-44c3-8a6c-c9af571765c3@kernel.org>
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
In-Reply-To: <fb2de06f-67d5-44c3-8a6c-c9af571765c3@kernel.org>

On Tue, Dec 01, 2026 at 06:51:33PM +0100, David Hildenbrand (Arm) wrote:
> On 12/1/26 18:49, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Low] mm/pgtable: malformed Fixes trailer and invalid SHA in commit
> >   message
> 
> Yes, that needs a fixup.
> 
> > - [Low] mm/pgtable: commit subject names pgd instead of pmd in
> >   offset_lockless list
> 
> That as well, I fixed that up on the patches I picked earlier.

Sorry for typo for last hash. and thanks.

-- 
Sincerely,
Yeoreum Yun
