Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920697;
	b=VIwmatpoE9DQYfdHG9sJ1M4ZQaJL/yN9LlGwKaJBK1eF/hIR/+7DwJVZEB59jCLtWK5P
	 QrCfSTu8QJmEdxrCfomhpq5Y3QZn0VWjgdChUZF66cbNb5DFuMrovXnocBECKomMUCD4z
	 ccAhft9FOWIPQ3NITMNdyrqM03glbjV5bhR0NWLveUU/fwJNXwFS739nHjwNKA8G7guGI
	 9hTcNnIv4zRvIyvbrKjPtakNueLuEY9WvsVIaPHf1sLpRmQepr3iDrZmSAgDHewpdKiqY
	 1yFXryssoHvKSyli+2o6/NPBTC0VA6KOx8BNK094BdAKZA+b68k8DWldxpuYqJFKqGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920697;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=13vtxZUxQZWYanAasgAWRV7IAeuH/9QpJPuHMdfGT7c=;
	b=q38JPChHagLdTecTlHt3fV6JYYUPrbQYg4FBtUE7OxoQciC+ErRapA3oY6DvVeaV/KU2
	 Tx2nfMhxTdzsL+uDwvz98wUfqkj7Z1KaBffpq8XE+cOn9dU7KQiAhSzjXhBsus8TdS/1/
	 V3RT35ZXoz3IEZWjgtW4t/8I8GtxoPObacw1e2eb89sIzzz4qsDYBJmh+ToIWWGiKshl5
	 3GSdrCI0EYF1pYIearMJuWd+tZAkO2sw8uMHCGgEbr5ByYCyBsw2qt7lEZiI5c9u9EPwk
	 YJdPqLN3FhFuuCatvYta1yEBhGUyoXadI2yWbO4HMk0Ux2zYjX1CGLglFbMpCqfh4gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V6iKYMwa;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8F0606A330;
	Thu, 10 Dec 2026 16:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE8F0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V6iKYMwa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796920696; x=1828456696;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=13vtxZUxQZWYanAasgAWRV7IAeuH/9QpJPuHMdfGT7c=;
  b=V6iKYMwa7jun4qCW6nUMihg86J9j8qxheTzEom3c8sUT3vrLnlP5B0M0
   AbTUZCZWWRTsNGq+zA1h/Kc8R7YH+vr2mLe4iE2cYHtxe+rynxG6sYMAy
   k4ecU/+OyvLqvc1Bh6J7lc681E1O1KGOBWSKJta7IJF5iYUGZ8oE8sxUH
   0QNNNbR71+cgjqrWU1ofgUZaCAdWe/Eu38IkXCf1P6xjZFwRBFSH8iox4
   GaYqt1Fqu9dBEk96hHqfESr6aaq1jF8RdxPje+xngX7zeReSB+IqyO4rZ
   cDwQo7DqtBURcgDwprWG2oPB6YluOTCi4usqtbeodbervS+F9nIXgLb/6
   w==;
X-CSE-ConnectionGUID: MH28m7pfSoKOlaIpcPfq+A==
X-CSE-MsgGUID: QNMj4wtASlm66jZaDhhb/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5796027"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5796027"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:38:16 -0800
X-CSE-ConnectionGUID: hOfuHSr+TOW1Heq672vjdw==
X-CSE-MsgGUID: iGX26YNMSwKQuj7A/ELiIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15518638"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa003.fm.intel.com with ESMTP; 10 Dec 2026 08:38:12 -0800
Date: Fri, 11 Dec 2026 00:26:07 +0800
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
Message-ID: <axrSn1pj5mbjEy44@yilunxu-OptiPlex-7050>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-5-peter.fang@intel.com>
 <axfDVTbGgIyrU4+x@yilunxu-OptiPlex-7050>
 <axiqY_n8T2XdsADs@intel.com>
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
In-Reply-To: <axiqY_n8T2XdsADs@intel.com>

On Tue, Dec 08, 2026 at 05:09:55PM -0800, Peter Fang wrote:
> On Tue, Dec 08, 2026 at 04:44:05PM +0800, Xu Yilun wrote:
> > > +	/*
> > > +	 * There is a 1:1 mapping between a quoting session in use and a
> > > +	 * quoting thread in the TDX-Module. Since KVM guarantees there are at
> > > +	 * least as many threads as logical CPUs, limit the number of sessions
> > > +	 * to the same number to ensure there is always a free thread. Using
> > > +	 * the module's own limit would make the ABI unpredictable.
> > > +	 *
> > > +	 * In a typical setup where TDs aren't oversubscribed, there is always a
> > > +	 * free session since each TD runs at most one session at a time.
> > > +	 * Otherwise, let userspace handle -EBUSY when sessions run out.
> > > +	 */
> > > +	session_id = ida_alloc_range(&tdx_quoting_ida, 0,
> > > +				     num_present_cpus() - 1, GFP_KERNEL);
> > > +	if (session_id == -ENOSPC)
> > > +		session_id = -EBUSY;
> > > +	if (session_id < 0) {
> > > +		ret = session_id;
> > > +		goto out_unpin_quote;
> > > +	}
> > > +
> > > +	ret = tdx_quote_generate(&kvm_tdx->td, session_id, virt_to_page(report),
> > > +				 gq.report_size, quote_pages, gq.quote_buf_size,
> > > +				 &quote_size, &cmd->hw_error);
> > > +
> > > +	ida_free(&tdx_quoting_ida, session_id);
> > 
> > Why does the TDX module expect the host to provide the session_id, and
> > given that the host just picks an arbitrary value and frees it anyway,
> > what's the point of needing/choosing the argument?
> 
> My mental model is that sessions are a global resource in the TDX
> module, and the session ID points to a slot inside the module. We
> actually discussed having the module allocate states internally or
> having the guest provide state pages in the TDG thread [1]. But now we
> are returning to the host-based approach so the kernel does the session
> allocation. In theory you could have more than one session per TD but
> it's not a common case.

The changelog says the kernel only allow one Quote request per TD at a
time. So I'm wondering if we really need a dedicate ida to manage the
session_id. Why not leverage some existing TD identifier? kvm_tdx->hkid?

> 
> [1] https://lore.kernel.org/all/24a751d16ba0dc37aa7774df5739f39734cf9aca.camel@intel.com/
> 
> > 
