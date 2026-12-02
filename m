Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241801;
	b=b2ozexYvuy05ZBd8Tlri/D/G1i8r8clzp9WuSnnTGel/F8rhS9JrejKvg69uNXA7m11U
	 aac+vSwHTIHOPfqAewULPjIhGEWaH4LYKfIZgrbdC4o7PQ8XZ/r5I9STtJwkg8mWqQ7pf
	 IG8fOR3O3tAIVr51ojIefBBXBJU3ho2I7VLO+UEL1Ds5PzNzyaJswU4ZVSGHBAevkj6rY
	 VSCszEriZb5ayDxY+Emsa0EKOfYHu+k9Ez3b/34s/VFIiz51gFkRluI+Pq1CsVbQAZo9M
	 ehVk5tn6bY+aigdF7PHzjCaZDonnugSZN3HFwW5CMlo8NhptXf9P9vPZZi8GyM+euuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241801;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FJrEO+e96QjMgcM/233cOVSDs23LcEUk+BGYLSeLPB4=;
	b=kNdqaNvZsoocf3X3jmOFojbg6ox+IxK35sCs4DqCYjDp8GZZGVc4qfft5nkyJFev/SoV
	 u06d71upK0Eqk76NURQJ+0sHvgKGR3SIWXtN5Q26AIN8Sjwbvr+ZbWtWzXUBcHbcdgl8g
	 QnyZoIdBirh6WyboQFC+bYz3xIQbzosKXcy0y6V2JCwnipzxtaBGGBZQoh4Wb1V4fNUPt
	 9iIPgwk5/sgdwMgenUQObKxDJTTc7DXdRP68cmXtZfIt6DFSmp1O4nkZPe+vOkFm4pf33
	 dNg+SeHY9VqnGJQAb74U303ix3eaoNsr966fA69Q7LR5HyhvFCD3jcj9LGqyi4vy9/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SSdqa7Zn;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EF8E606A686
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 20:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF8E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SSdqa7Zn
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3CFCB1570;
	Wed,  2 Dec 2026 12:03:16 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C253D3F86F;
	Wed,  2 Dec 2026 12:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796241799; bh=UiQhi1q58eD+W38/V353gs9hIKPjygdb9qjHoa1ndTI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=SSdqa7ZnNFPbNp/fyRTY8vYyrxe5EE89nTJgTdk3AY30+ZQHioYOpFzRsiBZ80J1a
	 MX0vhrotBMOoAjmo3zxRhEaAKrpCXGXRyznKlzvsWelhpmwiFOyyPjd/lShLVr2tB+
	 Ckm8D4WRsgZXOGuYvMvxaxdpMRyKQuAimED0KkqY=
Date: Wed, 2 Dec 2026 20:03:10 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	sashiko-reviews@lists.linux.dev,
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
	kvm@vger.kernel.org, Sohil Mehta <sohil.mehta@intel.com>
Subject: Re: [PATCH v4 12/20] x86/mm: Introduce helper for checking direct
 map 1G page support
Message-ID: <axB5fhoV2W9lZmZy@e129823.arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-12-9dec1da6a49a@arm.com>
 <sashiko-outbox-243896@kernel.org>
 <a47b228b-f908-4dc6-b658-c1c7864d5e3e@kernel.org>
 <aw9DMRzXjaJmTGQQ@e129823.arm.com>
 <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>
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
In-Reply-To: <36d2dc8f-0bba-40e3-9d69-d0d3feb9e77e@intel.com>

On Wed, Dec 02, 2026 at 11:18:12AM -0800, Dave Hansen wrote:
> On 12/1/26 13:59, Yeoreum Yun wrote:
> > Might below fix above issue?
> > 
> > @@ -1750,14 +1750,19 @@ static int populate_pud(struct cpa_data *cpa, unsigned long start, p4d_t *p4d,
> >         /* Map trailing leftover */
> >         if (start < end) {
> >                 long tmp;
> > +               unsigned long tail_end;
> > +               unsigned long nr_pages;
> > 
> >                 pud = pud_offset(p4d, start);
> >                 if (pud_none(*pud))
> >                         if (alloc_pmd_page(pud))
> >                                 return -1;
> > 
> > -               tmp = populate_pmd(cpa, start, end, cpa->numpages - cur_pages,
> > -                                  pud, pgprot);
> > +               tail_end = min_t(unsigned long, end, start + PUD_SIZE);
> > +               nr_pages = min_t(unsigned long, PUD_SIZE >> PAGE_SHIFT,
> > +                                  cpa->numpages - cur_pages);
> > +
> > +               tmp = populate_pmd(cpa, start, tail_end, nr_pages, pud, pgprot);
> >                 if (tmp < 0)
> >                         return cur_pages;
> 
> I don't think that's the right fix.
> 
> This will stop populate_pmd() from crashing. But it still leaves a chunk
> of the mapping empty. The logical error here is that this if() assumes a
> <1GB area needs to be mapped. With no 1GB pages, it can be >1GB and
> needs to be a loop, not an if().
> 
> I think populate_pmd() probably also needs some better sanity checking.

Sorry. just for a making a while but not change the if() to while().
and yes I think it seems enough like:

@@ -1748,20 +1748,26 @@ static int populate_pud(struct cpa_data *cpa, unsigned long start, p4d_t *p4d,
        }

        /* Map trailing leftover */
-       if (start < end) {
+       while (start < end) {
                long tmp;
+               unsigned long tail_end;
+               unsigned long nr_pages;

                pud = pud_offset(p4d, start);
                if (pud_none(*pud))
                        if (alloc_pmd_page(pud))
                                return -1;

-               tmp = populate_pmd(cpa, start, end, cpa->numpages - cur_pages,
-                                  pud, pgprot);
+               tail_end = min_t(unsigned long, end, start + PUD_SIZE);
+               nr_pages = min_t(unsigned long, PUD_SIZE >> PAGE_SHIFT,
+                               cpa->numpages - cur_pages);
+
+               tmp = populate_pmd(cpa, start, tail_end, nr_pages, pud, pgprot);
                if (tmp < 0)
                        return cur_pages;

                cur_pages += tmp;
+               start = tail_end;
        }
        return cur_pages;
 }
-- 
Sincerely,
Yeoreum Yun
