Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242970;
	b=U6cvTQP9E9lFG1YIMVhWDAw5mT5DDScLnkEC3Pd14l7l2+872kOo7bJdt2KrYO0CdHbV
	 2iqNZg4iTZ5lSzxVpk0vdBnon4Yz8SDx5sbM7ZENwD5N2pKZ59sluZYh1zJXy0L4NWypT
	 pUAeLM6bIKimXS98BhS2/g/X96+7Rc93HuwrqxM1CJfT1pJsnfjgMJPyozfqFqzDJkAqT
	 SfuiL3f+D9zCQqwN2+l1MSTU7lIf8umhxvUnSJro310O/1eq7h7nvB1IuVKY1Y894UaJN
	 V7YleOuylnKCzNSs02DiTcll7IUN0wXAJX80eAo93Pf/R45CyNyaEcjVUhNoVigE5zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242970;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Xcn5s1qakx7bAPK5iBqV7PIT5mKBsn1YdF24uG56rZg=;
	b=wYQCMrm0jtNIk/lxpU0Oq04lFXsUm/hxC+bEuzN07zqelZ0id7YSKw48PwgUtHeumZvW
	 aVj+bPHTUZkKs4gVt11EC4mXoqfMiHLF6iR6LpSrE4f2F6QKbZCsVdBRzYsmXWEWBT28R
	 u/Ukp1P3GomVpKNMWHXgivIXPQygRYpeTySOvnggGBEIVlK3fPEDH9tOFUPXrO4qctOtm
	 4RRi8Gt1gQkW7XnrRLu7cVUFEtHP49c0miSgzk7bqb/cC/93KdNtzRpGS9kNMz76sJzsO
	 lPSUC/3c6XDp2Pe1B7KxwxUQUA7H57rkVevDoVHvuNMSxh0tS9ExqAU7YpgxiqnZnYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="nw03/K8C";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4EC6606A332
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 20:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4EC6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nw03/K8C
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BDC2C2F;
	Wed,  2 Dec 2026 12:22:45 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 718103F86F;
	Wed,  2 Dec 2026 12:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796242968; bh=+uHBjbc0cop4cYLYmMr63ecfRk6+fylRBJ4Xljr9vLY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=nw03/K8CbCXziiSQHX28PePjo2NS/0ri94xIe5EOu9Q+LvZagSDvx4An7aVDRpGE8
	 I+WQs9IMRVeyRfayNSK9AUaUiNSS6/02OxfEhbvUcblw3MXq6Q4rJFe5pytRFjeeZO
	 l9gVXNe3IwlikG6NxcFnFQDoh5KBJdhUUEvW0E/g=
Date: Wed, 2 Dec 2026 20:22:38 +0000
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
Message-ID: <axB-DjG2GwoEVnuW@e129823.arm.com>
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

[...]
 
> This will stop populate_pmd() from crashing. But it still leaves a chunk
> of the mapping empty. The logical error here is that this if() assumes a
> <1GB area needs to be mapped. With no 1GB pages, it can be >1GB and
> needs to be a loop, not an if().
> 
> I think populate_pmd() probably also needs some better sanity checking.

And in case of popualte_pmd(), I think it doesn't need to be changed
since, populate_pgd() wouldn't be called for x86_32 where PGTABLE_LEVEL
is 2.


-- 
Sincerely,
Yeoreum Yun
