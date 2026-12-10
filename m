Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861316;
	b=aMeKSlRREenMI/HPMA8++vGBgVGfDJHqGghQlM0Pdw0BuAqpgsVhLdNU6zS8YaCkCIUa
	 kNWYM4sE9g1U7jU+M5H8Udupnei8isB1tPKZ6+p9sl902ojkn5iFjDTINO3Y+KQ7qRiuC
	 HsN3DR3PNqQBWwgCJ5R1dhWMpyuUTAYqmq2Jdb4HeOWxFXBQBp7n3A0vawXdqacx/cnPk
	 CG9EvEpF723F74UshvFRUWTt0xtRV68MTN3quIoOEvwwGpg4gEKIhgPEPVaPTM0aZVnFK
	 PB8Z7vhALnQON/3mc+HIAwYpn/mchbPwsw3Rz4iIi8tJyraJgRUJ+K++o09d0ZFEsZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861316;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5qJSm3fdlZD6DGCySaTVtJRFF0HkufRAQpJ9q3KhXbg=;
	b=GVNYga/c3gAcuiC41hFro4r3PthlfLbwDdoVtlVgFZ1Qh06k6O2qwqYGUbc7ttHgEH8z
	 qykLMM3YsW74D8+YjV98pEObuHrvrheQuyVUZiQjd/3CgKkFisGIONuSCEIrCYbGCgyOd
	 snubeGxHCxkZyNlzbhdfqgC0UncC+2axw/27h8Xjz118BHLnsxZrMzk1jFcsZdfz9Ys2S
	 k7k110z4Luq7WbQGWGRRYvnlNa0FmpbMYO1F1zSOXXmvGgmA0e8hLFaZNKxP4ma4QFwoH
	 mt8jw2rH1eZjJTIwp5fA0C1xG30Rs4qxZdd+TuobhqPj7eEneH2eOYeCwPqyH+CtuzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JethjndD;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3055606A31A;
	Thu, 10 Dec 2026 00:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3055606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JethjndD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796861316; x=1828397316;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=5qJSm3fdlZD6DGCySaTVtJRFF0HkufRAQpJ9q3KhXbg=;
  b=JethjndDVtzv/jOaVVmiKsbfACWc/zLOVYjX0zMqMwaKbf3moyw4pAyG
   95izoYfheyNrrqjVgEjB3pgwgRFYBysHSeNCi4uE/2/hpKTtNdNvaRVUf
   tGWmPTeasXU6aeGP2/jFlFAjCUSu/Koc+kgODApMvRtFtQhKJQ25ux3mo
   iBawnOngBNy5h+Y9Q9MwmNnbu8FSMg8iVmz1bxwIu2a2I1duopo52azt5
   dpyXMuq7+3CEy1noF0chlKMMSibpDwu0J5PNbVhujrY5tuI9wq/RCLCPx
   7EM1WnzITpWrw+48RD2uok8sd2iyb2P8IvJ58dAS78CHPr0R5ZbJIya06
   g==;
X-CSE-ConnectionGUID: z/EV3yARTU2Z8gZYVJ0aSg==
X-CSE-MsgGUID: XRw9IRB9TS+DWIlKxfJjDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5861973"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5861973"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 16:08:35 -0800
X-CSE-ConnectionGUID: YlCIeyqzTnGNKovgYID4OQ==
X-CSE-MsgGUID: 3NDFDfstSoKnI3iPJ+C8Yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15958408"
Received: from aduenasd-mobl5.amr.corp.intel.com (HELO [10.125.108.245]) ([10.125.108.245])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 16:08:35 -0800
Message-ID: <2c3a581d-5b08-4455-bb16-bb783ae8401f@intel.com>
Date: Wed, 9 Dec 2026 16:08:32 -0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/2] TDX: P-SEAMLDR: Support large TDX modules and
 sigstructs
To: Chao Gao <chao.gao@intel.com>, x86@kernel.org,
 linux-coco@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: yilun.xu@intel.com, arjan.van.de.ven@intel.com,
 binbin.wu@linux.intel.com, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
 <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, "H. Peter Anvin" <hpa@zytor.com>
References: <20261209083305.15163-1-chao.gao@intel.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261209083305.15163-1-chao.gao@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Chao,

I mentioned some of this in our internal chat, but I'll put it here for
posterity. This series still needs work. It's trying to do too much in
one patch, and it is conflating two very different things:

 1. The TDX P-SEAMLDR module loading ABI
and
 2. The Linux kernel allocation policy for the P-SEAMLDR API buffers

I really want those concepts to be separate.

The _main_ thing this does is introduce a structure just for the
allocation policy. Who needs ASCII art when you have this:

struct seamldr_alloc {
        struct seamldr_params    root;
        struct seamldr_tail_page tail_pages[SEAMLDR_ALLOC_TAIL_PAGES];
} __packed;

That makes the data structures plain enough that even my tiny brain can
understand their layout.

Here's a patch set that fixes those things it was <gasp> 100%
hand-coded, without any help from an LLM. How quaint, eh? It compiles on
one config. Here's a tag:

> https://git.kernel.org/pub/scm/linux/kernel/git/daveh/devel.git/log/?h=bigseamldr

This is not a masterpiece. It's still a little rickety and bounces
around conceptually quite a bit. But I *MASSIVELY* prefer this to doing
everything in a single patch. It's the best I could do in a morning.

The single patch tries to solve about 10 different problems at once and
dance around all of them. The broken-out series tackles them much more
sequentially.

Any chance you would be interested in adopting something similar to this
approach for your next submission?

Arjan also had some ideas that the code that manages the population of
the head and tail arrays could be unified. I'm less sold on this part,
but here is -- in contrast to the rest of this pile and to prove I'm not
a luddite -- a vibe coded stab at that:

https://hansen.beer/~dave/intel/unify-populate_module_pa_list.patch
