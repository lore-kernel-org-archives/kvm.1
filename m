Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349376;
	b=y0clHyfHbkbSzlBknKYOzyUHVJqeo5sJIC2pt1zpFclKJktfnlP3YBJum/e8uJQQDGXi
	 hP955+yshaxbuKrQfqkEtPJwJXwsDU+9PkP716IJlX2wQFxXXDpEhEucFTk3/kROhxhhC
	 h8SJQGft9NwARO9ys3jOUTIluHBRDVZJuDrHmEtMrQnd8QxzigJnYixMNapIC66wrfq54
	 7CrlTyX5f0VIRgZC9fMNa6jpeMflY2iJnNUaRFWtQLlew74TBhoyD+jwGbGBabbss0TGk
	 C8Ee7kswxaImSg6nbCQlEPV0Y9IYBwBonGGbYajU528ezCpfaPRbWRVEadUSl6jqZsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349376;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HRVDa6Tf/490oQGiRk8A4rr/4U6qpv7oQu5EtYdO8Nw=;
	b=3eD0T1Gb0mFgdMlXN0Cdu0rAJ41O+HaPzwYMqR+rf4bnMoxr+s7xg1d7xzVCAE5IKNNO
	 Fwfu9DW2s/3En7J33LWX1EVTyWvAcCfMwM2ZiHQvZM+1bCoB5hUP7H8Ff8Adsw7JEdeWa
	 WoD29NEjHT+8YOP08xosyKYlb+5uSzXVV0A8Lj75QrIinEZFnyXGnXwJLYW/1gadJhOki
	 0dKHt1WjreUW3q2tRmM8mwmLY0GloamEY+y2QCKFLUPw5s4Tglpqp7TDPziIOqYodejIZ
	 hkAtw2BLhU/LRzzN2DhRoHgWMHpf7Mr5BYpB6GypZ7/XLEyyoZHMZ9kPjdoQVo6HOag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eYhQgtPY;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF550606A321;
	Tue, 15 Dec 2026 15:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF550606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eYhQgtPY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797349376; x=1828885376;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=HRVDa6Tf/490oQGiRk8A4rr/4U6qpv7oQu5EtYdO8Nw=;
  b=eYhQgtPY97bYfNvto2KsSVTQlHyTaF8w1kcJ2P5KkOI1chcnap3ZiGt5
   NIbQxCZLqNVn7FTpXBBFOq7vxnMRuneGwOPatQqfqetfcpkHDSyJ2QWpl
   ujQAFUX6UD7zqe1AIhYYv673e4i0vB9aE+fVI9UxDsa1vq2w0RhCNrdfd
   bjHZQ8Ezd534CwBdR+bcDS34bixnJfqRgP34ssSSVgEtCTrjUzOIo/jnf
   3C+mC2fDaVbDDbvACUKxJiY4U8XLH5Aisrpq+jT6l473pxmbkNrgXQB6o
   5uWAuyVYHhaboEPyym1igxHjGoG86p541y9YjYPf+AIU8jkLm08WndTq+
   Q==;
X-CSE-ConnectionGUID: 5m02xFNNRcicYcwxtMhj0Q==
X-CSE-MsgGUID: 0rqsJ9yTS3q2q8n4cmdCVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6361706"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6361706"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 07:42:56 -0800
X-CSE-ConnectionGUID: Z4IQ2MV+RP+ZlNV52iGEeQ==
X-CSE-MsgGUID: pPPb2NfxTs+ZbLOAS/xrFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17713925"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa010.fm.intel.com with ESMTP; 15 Dec 2026 07:42:50 -0800
Date: Tue, 15 Dec 2026 23:30:04 +0800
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
Message-ID: <ayFc/OumW0wJz8Nw@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
 <axfDVTbGgIyrU4+x@yilunxu-OptiPlex-7050>
 <axiqY_n8T2XdsADs@intel.com>
 <axrSn1pj5mbjEy44@yilunxu-OptiPlex-7050>
 <axttgROKUMxHzECu@intel.com>
 <ax+jJAe6pQ5I8zpJ@yilunxu-OptiPlex-7050>
 <ayB88djf7jh5hnp8@intel.com>
 <ayEGJ8aFRxekTJ3h@yilunxu-OptiPlex-7050>
 <ayEVSVnKtGDX15un@intel.com>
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
In-Reply-To: <ayEVSVnKtGDX15un@intel.com>

On Tue, Dec 15, 2026 at 02:31:49AM -0800, Peter Fang wrote:
> On Tue, Dec 15, 2026 at 05:19:35PM +0800, Xu Yilun wrote:
> > > > 
> > > > No, I'm not suggesting any TDX module change right now. I'm just asking
> > > > the possibility of removing the session_id IDA management to reduce LOC,
> > > > e.g.:
> > > > 
> > > > 	/* Explain why use hkid for session_id arg, if feasible */
> > > > 	ret = tdx_quote_generate(&kvm_tdx->td, kvm_tdx->hkid, virt_to_page(report),
> > > > 				 gq.report_size, quote_pages, gq.quote_buf_size,
> > > > 				 &quote_size, &cmd->hw_error);
> > > 
> > > Oh I see. So how do you propose we map kvm_tdx->hkid to
> > > [0, NUM_SESSIONS - 1]? The module doesn't always provide as many
> > > sessions as the total number of available hkids. There can be more hkids
> > > than the number of CPUs (the oversubscription case).
> > 
> > But from your description, we are not expected to play well with
> > oversubscription, is it?
> > 
> > And from your latest reply:
> > 
> >  1. TDX supported sessions < num_pcpu		=> -EIO
> >  2. TDX supported sessions == num_pcpu < num_vm	=> -EBUSY
> > 
> > Do we really have to make so many policies? I actually don't think
> > userspace can understand what they mean. Can't it just be simple:
> > 
> >    TDX supported sessions < num_vm		=> failure
> 
> Hmm... I was under the impression that oversubscription cases don't have
> to work well, but should not just fall over. But maybe this can be
> improved later and I can just keep it simple.
> 
> But even if we go with "TDX supported sessions < num_vm => failure", how
> would we map kvm_tdx->hkid to session ID?

I can think of something like:

int tdx_quote_generate(struct tdx_td *td, int hkid, ...)
{
	u16 session_id = hkid - tdx_guest_keyid_start;

	...
}

mm.. this is far from good. If you don't like it let's put aside this
HKID based approach, unless someone feels bad that KVM has to understand
the quote session.

> 
> > 
> > > 
> > > > 
> > > > > But there is no hard security
> > > > > requirement for a TD to only get one quote at a time (even though it's a
> > > > > common design choice).
> > > > 
> > > > The kernel doesn't have to retain the same flexibility as the module
> > > > provides. If per-TD quoting is what we want and the fw ABI doesn't stop
> > > > us from doing that , we can implement our code that way, is it?
> > > 
> > > Same question as above.
