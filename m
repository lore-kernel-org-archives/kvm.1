Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327146;
	b=m3EK5YA28L5uzNptBV+MQIsY7xYwCPdz9qqiiJcM9M9rqnTdRsrGKHATdVzO2SSGml+f
	 /oPofhE1kwYkSBgCZRISI9+kqE2UNcORwFu8sglFRdICsCKYgR5RBMaQQU0NWWzskwors
	 gHnL9YRgjqLZuhqyZpaxh5N/G55Z7HAQsus/37PdiUXRsytK8X9y6AWijOMe3x4iGV3Uw
	 zpB5iRhhcIqdeFl/NUmG+mmq2AMv9D+vgdaEnn6WWlwr7lOjv4Adr9lcmfOABM46LKILY
	 OywXL7dOm4+nqPlCi4Pzgb9EJg6YeMg5BXOXjgvXSYfmP/29vUSmXleBeKYsVWQPuRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327146;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UUyEbeBW2J+2EnuQiFDpZCAjTU839mS4adzWKNlNtQg=;
	b=EQQ41EOzTBrvAgIKWla5zF9V8rO8uXE2Jqh4wXC4AuH2q5jdaRsc2VgA7itovBbrwyQX
	 Qv3mg5GuRobMDEQtn4BFkFEohfFsyl8xbKXMXD8vKLoGnz6RfMAJZO9B+MMdD4e5yFl96
	 LRHYn/mAKjmxxeQQj+aTJNpayEasC0jEfBj1WRzimwstrT3DXG8etAm42rqdyRzwxp2z4
	 wFH4YXNz3jsXa7RODk3xl/vcmL1DGGluDiQd3hXg2eLPYMGNZ/gMHV4y2FhIupz2sIeT3
	 kqBh8n8x9PIEWefTn3X29oqw8bvlmXs2H3+OHjT2b4dawxpz84loD+hycnpmcmvQbpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NBPNf9u9;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DDF606A31F;
	Tue, 15 Dec 2026 09:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87DDF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NBPNf9u9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797327146; x=1828863146;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UUyEbeBW2J+2EnuQiFDpZCAjTU839mS4adzWKNlNtQg=;
  b=NBPNf9u9494Z0+qC+2ZrMfLl9NYZotz1UsnwkIT3el+FJIcEP05JUTs/
   ZJo3e/Mdiix6R+RgWxDRLFO59wupQA3hyYpKx4lVPhlrM3HX4fReB4yOZ
   PUJHMVtR5WuGJrO7XE7Yzwl3bb62ZXXtdVZi5L3RZxVWprY69/9tCWtY/
   5uure7j+AjYLkOOusliCk1RwFsAhFfjUjONXNSutA4+2/gYkDEppfmUN7
   YC6NrgPYSfTP3Z8npoyYYCHDBuRXUhDheVEus8+5kSzLW/ihbCgL3ugoU
   mtpy5rzMLHAfr3lZ5LXcFNQXN0tTh20AePvHGLY8oldN+KYEvOnCSmWGn
   Q==;
X-CSE-ConnectionGUID: ZKyxeJ//Tiy6jE8jV2b3YQ==
X-CSE-MsgGUID: qeYLqvQHRL+EM7o6iJvs9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6270351"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6270351"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 01:32:25 -0800
X-CSE-ConnectionGUID: 2HvRkl71Tcu8Ufw8sf/cvg==
X-CSE-MsgGUID: 8kJAA6whRjud+b7AQM1CYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17154854"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 01:32:19 -0800
Date: Tue, 15 Dec 2026 17:19:35 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Peter Fang <peter.fang@intel.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev, kvm@vger.kernel.org,
	Jason Gunthorpe <jgg@nvidia.com>,
	Tony Lindgren <tony.lindgren@linux.intel.com>,
	Chao Gao <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Kishen Maloor <kishen.maloor@intel.com>,
	Nikolay Borisov <nik.borisov@suse.com>,
	Elena Reshetova <elena.reshetova@intel.com>
Subject: Re: [PATCH v3 4/8] KVM: TDX: Add KVM_TDX_GET_QUOTE sub-ioctl for
 quoting
Message-ID: <ayEGJ8aFRxekTJ3h@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
 <axfDVTbGgIyrU4+x@yilunxu-OptiPlex-7050>
 <axiqY_n8T2XdsADs@intel.com>
 <axrSn1pj5mbjEy44@yilunxu-OptiPlex-7050>
 <axttgROKUMxHzECu@intel.com>
 <ax+jJAe6pQ5I8zpJ@yilunxu-OptiPlex-7050>
 <ayB88djf7jh5hnp8@intel.com>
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
In-Reply-To: <ayB88djf7jh5hnp8@intel.com>

On Mon, Dec 14, 2026 at 03:34:09PM -0800, Peter Fang wrote:
> On Mon, Dec 14, 2026 at 04:04:52PM +0800, Xu Yilun wrote:
> > On Thu, Dec 10, 2026 at 07:26:57PM -0800, Peter Fang wrote:
> > > On Fri, Dec 11, 2026 at 12:26:07AM +0800, Xu Yilun wrote:
> > > > > > 
> > > > > > Why does the TDX module expect the host to provide the session_id, and
> > > > > > given that the host just picks an arbitrary value and frees it anyway,
> > > > > > what's the point of needing/choosing the argument?
> > > > > 
> > > > > My mental model is that sessions are a global resource in the TDX
> > > > > module, and the session ID points to a slot inside the module. We
> > > > > actually discussed having the module allocate states internally or
> > > > > having the guest provide state pages in the TDG thread [1]. But now we
> > > > > are returning to the host-based approach so the kernel does the session
> > > > > allocation. In theory you could have more than one session per TD but
> > > > > it's not a common case.
> > > > 
> > > > The changelog says the kernel only allow one Quote request per TD at a
> > > > time. So I'm wondering if we really need a dedicate ida to manage the
> > > > session_id. Why not leverage some existing TD identifier? kvm_tdx->hkid?
> > > 
> > > Hmm... That was an effort to protect the uABI so that a greedy TD
> > > wouldn't be able to make other TDs wait. For example a userspace VMM
> > > could in theory flood the kernel with quoting ioctls (even if there is
> > > no guest vCPU asking for a quote). So to me it feels more like an
> > > implementation choice. Using kvm_tdx->hkid (or any per-TD identifier) is
> > > an interesting idea. I think the tradeoff is that it puts a new
> > > restriction in the quoting architecture.
> > 
> > No, I'm not suggesting any TDX module change right now. I'm just asking
> > the possibility of removing the session_id IDA management to reduce LOC,
> > e.g.:
> > 
> > 	/* Explain why use hkid for session_id arg, if feasible */
> > 	ret = tdx_quote_generate(&kvm_tdx->td, kvm_tdx->hkid, virt_to_page(report),
> > 				 gq.report_size, quote_pages, gq.quote_buf_size,
> > 				 &quote_size, &cmd->hw_error);
> 
> Oh I see. So how do you propose we map kvm_tdx->hkid to
> [0, NUM_SESSIONS - 1]? The module doesn't always provide as many
> sessions as the total number of available hkids. There can be more hkids
> than the number of CPUs (the oversubscription case).

But from your description, we are not expected to play well with
oversubscription, is it?

And from your latest reply:

 1. TDX supported sessions < num_pcpu		=> -EIO
 2. TDX supported sessions == num_pcpu < num_vm	=> -EBUSY

Do we really have to make so many policies? I actually don't think
userspace can understand what they mean. Can't it just be simple:

   TDX supported sessions < num_vm		=> failure

> 
> > 
> > > But there is no hard security
> > > requirement for a TD to only get one quote at a time (even though it's a
> > > common design choice).
> > 
> > The kernel doesn't have to retain the same flexibility as the module
> > provides. If per-TD quoting is what we want and the fw ABI doesn't stop
> > us from doing that , we can implement our code that way, is it?
> 
> Same question as above.
